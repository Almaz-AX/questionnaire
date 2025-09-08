// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_questions_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GetQuestionsParams _$GetQuestionsParamsFromJson(Map<String, dynamic> json) =>
    _GetQuestionsParams(
      userId: (json['user_id'] as num?)?.toInt(),
      departmentId: (json['department_id'] as num?)?.toInt(),
      limit: (json['limit'] as num?)?.toInt() ?? 5,
      offset: (json['offset'] as num?)?.toInt() ?? 0,
      productName: json['product_name'] as String?,
      productNumber: (json['product_number'] as num?)?.toInt(),
      departmentFrom: json['department_from'] as String?,
      authorFio: json['author_fio'] as String?,
      status: $enumDecodeNullable(_$StatusEnumMap, json['status']),
      sortBy: $enumDecodeNullable(_$SortByEnumMap, json['sort_by']),
      sortDir: $enumDecodeNullable(_$SortDirEnumMap, json['sort_dir']),
      dateFrom: (json['date_from'] as num?)?.toInt(),
      dateTo: (json['date_to'] as num?)?.toInt(),
    );

Map<String, dynamic> _$GetQuestionsParamsToJson(
  _GetQuestionsParams instance,
) => <String, dynamic>{
  if (instance.userId case final value?) 'user_id': value,
  if (instance.departmentId case final value?) 'department_id': value,
  'limit': instance.limit,
  'offset': instance.offset,
  if (instance.productName case final value?) 'product_name': value,
  if (instance.productNumber case final value?) 'product_number': value,
  if (instance.departmentFrom case final value?) 'department_from': value,
  if (instance.authorFio case final value?) 'author_fio': value,
  if (_$StatusEnumMap[instance.status] case final value?) 'status': value,
  if (_$SortByEnumMap[instance.sortBy] case final value?) 'sort_by': value,
  if (_$SortDirEnumMap[instance.sortDir] case final value?) 'sort_dir': value,
  if (instance.dateFrom case final value?) 'date_from': value,
  if (instance.dateTo case final value?) 'date_to': value,
};

const _$StatusEnumMap = {
  Status.open: 'open',
  Status.closed: 'closed',
  Status.canceled: 'canceled',
};

const _$SortByEnumMap = {
  SortBy.product_name: 'product_name',
  SortBy.product_number: 'product_number',
  SortBy.department_from: 'department_from',
  SortBy.created_at: 'created_at',
};

const _$SortDirEnumMap = {
  SortDir.asc: 'asc',
  SortDir.desc: 'desc',
  SortDir.date_from: 'date_from',
};
