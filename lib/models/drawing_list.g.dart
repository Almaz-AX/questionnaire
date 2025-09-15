// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'drawing_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DrawingList _$DrawingListFromJson(Map<String, dynamic> json) => _DrawingList(
  cwd: json['cwd'] as String,
  breadcrumbs:
      (json['breadcrumbs'] as List<dynamic>)
          .map((e) => Breadcrumb.fromJson(e as Map<String, dynamic>))
          .toList(),
  total: (json['total'] as num).toInt(),
  page: (json['page'] as num).toInt(),
  perPage: (json['per_page'] as num).toInt(),
  items:
      (json['items'] as List<dynamic>)
          .map((e) => Drawing.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$DrawingListToJson(_DrawingList instance) =>
    <String, dynamic>{
      'cwd': instance.cwd,
      'breadcrumbs': instance.breadcrumbs,
      'total': instance.total,
      'page': instance.page,
      'per_page': instance.perPage,
      'items': instance.items,
    };

_Breadcrumb _$BreadcrumbFromJson(Map<String, dynamic> json) =>
    _Breadcrumb(label: json['label'] as String, path: json['path'] as String);

Map<String, dynamic> _$BreadcrumbToJson(_Breadcrumb instance) =>
    <String, dynamic>{'label': instance.label, 'path': instance.path};
