// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'drawing_list_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DrawingListParams _$DrawingListParamsFromJson(Map<String, dynamic> json) =>
    _DrawingListParams(
      path: json['path'] as String?,
      q: json['q'] as String?,
      sortBy: $enumDecodeNullable(_$SortByEnumMap, json['sort_by']),
      sortDir: $enumDecodeNullable(_$SortDirEnumMap, json['sort_dir']),
      only: $enumDecodeNullable(_$OnlyEnumMap, json['only']),
      page: (json['page'] as num?)?.toInt() ?? 1,
      perPage: (json['per_page'] as num?)?.toInt() ?? 100,
    );

Map<String, dynamic> _$DrawingListParamsToJson(
  _DrawingListParams instance,
) => <String, dynamic>{
  if (instance.path case final value?) 'path': value,
  if (instance.q case final value?) 'q': value,
  if (_$SortByEnumMap[instance.sortBy] case final value?) 'sort_by': value,
  if (_$SortDirEnumMap[instance.sortDir] case final value?) 'sort_dir': value,
  if (_$OnlyEnumMap[instance.only] case final value?) 'only': value,
  'page': instance.page,
  'per_page': instance.perPage,
};

const _$SortByEnumMap = {
  SortBy.name: 'name',
  SortBy.size: 'size',
  SortBy.mtime: 'mtime',
  SortBy.type: 'type',
};

const _$SortDirEnumMap = {SortDir.asc: 'asc', SortDir.desc: 'desc'};

const _$OnlyEnumMap = {Only.files: 'files', Only.dirs: 'dirs'};
