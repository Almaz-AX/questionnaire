import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:questionnaire/features/archive/pdf_mini_frame.dart';
import 'package:questionnaire/features/injection_container.dart';
import 'package:questionnaire/features/repository/questionnaire_repository/questionnaire_repository.dart';
import 'package:questionnaire/models/drawing.dart';
import 'package:url_launcher/url_launcher.dart';
import 'bloc/archive_bloc.dart';

class ArchiveScreen extends StatelessWidget {
  const ArchiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (_) =>
              ArchiveBloc(repository: container<QuestionnaireRepository>())
                ..add(ArchiveInit()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Архив', style: TextStyle(color: Colors.white)),
        ),
        body: Row(
          children: const [
            _TreePane(),
            VerticalDivider(width: 1),
            Expanded(child: _ViewerPane()),
          ],
        ),
      ),
    );
  }
}

class _TreePane extends StatefulWidget {
  const _TreePane();

  @override
  State<_TreePane> createState() => _TreePaneState();
}

class _TreePaneState extends State<_TreePane> {
  double _width = 320.0;
  final double _minWidth = 200.0;
  final double _maxWidth = 800.0;

  void _handleWidthChange(double delta) {
    setState(() {
      _width = (_width + delta).clamp(_minWidth, _maxWidth);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _width,
      child: Stack(
        children: [
          // Основное содержимое дерева
          BlocBuilder<ArchiveBloc, ArchiveState>(
            builder: (context, s) {
              if (s.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (s.error != null) {
                return Center(child: Text('Ошибка: ${s.error}'));
              }

              return ListView(
                children: [
                  for (final it in s.root)
                    it.isDir
                        ? _DirNode(path: it.path, name: it.name, level: 0)
                        : _FileTile(file: it, level: 0),
                ],
              );
            },
          ),

          // Ползунок для изменения ширины
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: MouseRegion(
              cursor: SystemMouseCursors.resizeLeftRight,
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onPanUpdate: (details) => _handleWidthChange(details.delta.dx),
                child: const SizedBox(
                  width: 4,
                  child: VerticalDivider(width: 1),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DirNode extends StatelessWidget {
  final String path;
  final String name;
  final int level;
  const _DirNode({required this.path, required this.name, required this.level});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ArchiveBloc, ArchiveState>(
      buildWhen:
          (a, b) =>
              a.expanded[path] != b.expanded[path] ||
              a.dirCache[path] != b.dirCache[path] ||
              a.loadingPaths.contains(path) != b.loadingPaths.contains(path),
      builder: (context, s) {
        final isOpen = s.expanded[path] == true;
        final children = s.dirCache[path];
        final isLoading = s.loadingPaths.contains(path);

        return Container(
          padding: EdgeInsets.only(left: 3.0 + (level * 3.0)),
          child: ExpansionTile(
            leading: const Icon(Icons.folder),
            title: Text(name),
            initiallyExpanded: isOpen,
            onExpansionChanged: (_) {
              context.read<ArchiveBloc>().add(ArchiveToggleDir(path: path));
            },
            children: [
              if (isLoading)
                const Padding(
                  padding: EdgeInsets.all(12),
                  child: LinearProgressIndicator(),
                )
              else if (children != null)
                ...children.map(
                  (it) =>
                      it.isDir
                          ? _DirNode(
                            path: it.path,
                            name: it.name,
                            level: level + 1,
                          )
                          : _FileTile(file: it, level: level + 1)
                ),
            ],
          ),
        );
      },
    );
  }
}

class _FileTile extends StatelessWidget {
  final Drawing file;
  final int level;
  const _FileTile({required this.file, required this.level});

  @override
  Widget build(BuildContext context) {
    final isPdf =
        file.ext.toLowerCase() == '.pdf' ||
        file.name.toLowerCase().endsWith('.pdf');
    return BlocBuilder<ArchiveBloc, ArchiveState>(
      builder: (context, state) {
        final isSelected = state.selected?.path == file.path;
        return Container(
          margin: EdgeInsets.all(1),
          padding: EdgeInsets.only(left: 3.0 + (level * 3.0)),
          child: Tooltip(
            key: ValueKey(file.path),
            waitDuration: Duration(seconds:5),
                message:
                    isPdf
                        ? 'Нажмите дважды чтобы открыть документ в новом окне'
                        : '',
            child: InkWell(
              onTap:
                  file.viewUrl != null
                      ? () {
                        context.read<ArchiveBloc>().add(
                          ArchiveSelectFile(file: file),
                        );
                      }
                      : null,
              onDoubleTap:
                  isPdf && file.viewUrl != null
                      ? () async {
                        final api = container<Dio>().options.baseUrl.replaceFirst('/api/v1/', '');
                        final url = ('$api${file.viewUrl!}');
            
                        await launchUrl(
                          Uri.parse(url),
                          webOnlyWindowName: '_blank',
                        );
                      }
                      : null,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                child: Row(
                  children: [
                    Icon(
                      isPdf ? Icons.picture_as_pdf : Icons.insert_drive_file,
                      color:
                          isSelected
                              ? Theme.of(context).colorScheme.primary
                              : Colors.grey[700],
                      size: 24,
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        file.name.replaceFirst('.pdf', ''),
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 18,
                          color:
                              isSelected
                                  ? Theme.of(context).colorScheme.primary
                                  : null,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ViewerPane extends StatelessWidget {
  const _ViewerPane();
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ArchiveBloc, ArchiveState>(
      buildWhen: (a, b) => a.selected != b.selected,
      builder: (context, s) {
        final f = s.selected;
        if (f == null) {
          return const Center(child: Text('Выберите файл в меню слева'));
        }
        if ((f.viewUrl ?? '').isEmpty) {
          return const Center(child: Text('Не найдена ссылка на файл'));
        }
        if (!kIsWeb) {
          return const Center(
            child: Text('Inline PDF viewer works on Web only'),
          );
        }
        return Padding(
          padding: const EdgeInsets.all(12),
          child: PdfMiniFrame(apiViewUrl: f.viewUrl!),
        );
      },
    );
  }
}

class HtmlElementView extends StatelessWidget {
  final String viewType;
  const HtmlElementView({super.key, required this.viewType});
  @override
  Widget build(BuildContext context) => HtmlElementView(viewType: viewType);
}
