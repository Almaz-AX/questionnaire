import 'dart:ui_web' as ui;
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:questionnaire/features/injection_container.dart';
import 'package:web/web.dart' as web;

class PdfMiniFrame extends StatefulWidget {
  final String apiViewUrl; // напр.: /api/v1/drawing/view/tokarev_test.pdf
  final double zoom;
  const PdfMiniFrame({super.key, required this.apiViewUrl, this.zoom = 1.2});

  @override
  State<PdfMiniFrame> createState() => _PdfMiniFrameState();
}

class _PdfMiniFrameState extends State<PdfMiniFrame> {
  late final String _viewType;
  web.HTMLIFrameElement? _iframe; // <- держим ссылку, чтобы обновлять src

  @override
  void initState() {
    super.initState();
    _viewType =
        'pdf-mini-${DateTime.now().microsecondsSinceEpoch}-${identityHashCode(this)}';

    // ignore: undefined_prefixed_name
    ui.platformViewRegistry.registerViewFactory(_viewType, (int _) {
      final f =
          web.HTMLIFrameElement()
            ..setAttribute('style', 'border:none;width:100%;height:100%')
            ..setAttribute('loading', 'lazy')
            ..setAttribute('referrerpolicy', 'no-referrer');
      _iframe = f;
      _setViewerSrc(); // первый показ
      return f;
    });
  }

  Uri get _apiBase => Uri.parse(container<Dio>().options.baseUrl);
  String get _filesHost {
    final h = _apiBase.host;
    if (h.isNotEmpty && h != 'localhost' && h != '127.0.0.1') return h;
    return web.window.location.hostname;
  }

  String _fileUrlOn8080(String apiViewPath) {
    final path = apiViewPath.startsWith('/') ? apiViewPath : '/$apiViewPath';
    return Uri(
      scheme: _apiBase.scheme,
      host: _filesHost,
      port: 8080,
      path: path,
    ).toString();
  }

  String _viewerUrlOn8080(String fileUrl, double zoom) {
    // cache-buster ?v=ts чтобы браузер точно перезагрузил iframe
    final viewerBase =
        Uri(
          scheme: _apiBase.scheme,
          host: _filesHost,
          port: 8080,
          path: '/pdfjs/mini.html',
          queryParameters: {
            'v': DateTime.now().millisecondsSinceEpoch.toString(),
          },
        ).toString();
    return '$viewerBase#url=${Uri.encodeComponent(fileUrl)}&zoom=$zoom';
  }

  void _setViewerSrc() {
    if (_iframe == null) return;
    final fileUrl = _fileUrlOn8080(widget.apiViewUrl);
    print(fileUrl);
    final viewer = _viewerUrlOn8080(fileUrl, widget.zoom);
    _iframe!.src = viewer;
  }

  @override
  void didUpdateWidget(covariant PdfMiniFrame oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.apiViewUrl != widget.apiViewUrl ||
        oldWidget.zoom != widget.zoom) {
      _setViewerSrc(); // переключаем файл/масштаб
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) return const SizedBox.shrink();
    return SizedBox.expand(child: HtmlElementView(viewType: _viewType));
  }
}
