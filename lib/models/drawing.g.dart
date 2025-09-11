// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'drawing.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Drawing _$DrawingFromJson(Map<String, dynamic> json) => _Drawing(
  name: json['name'] as String,
  isDir: json['is_dir'] as bool,
  size: (json['size'] as num).toInt(),
  mtime: (json['mtime'] as num).toInt(),
  mtimeH: json['mtime_h'] as String,
  ext: json['ext'] as String,
  path: json['path'] as String,
  viewUrl: json['view_url'] as String?,
  downloadUrl: json['download_url'] as String?,
);

Map<String, dynamic> _$DrawingToJson(_Drawing instance) => <String, dynamic>{
  'name': instance.name,
  'is_dir': instance.isDir,
  'size': instance.size,
  'mtime': instance.mtime,
  'mtime_h': instance.mtimeH,
  'ext': instance.ext,
  'path': instance.path,
  'view_url': instance.viewUrl,
  'download_url': instance.downloadUrl,
};
