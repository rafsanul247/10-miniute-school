// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoticeFeedDto _$NoticeFeedDtoFromJson(Map<String, dynamic> json) =>
    _NoticeFeedDto(
      serverTime: DateTime.parse(json['server_time'] as String),
      notices: (json['notices'] as List<dynamic>)
          .map((e) => NoticeDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NoticeFeedDtoToJson(_NoticeFeedDto instance) =>
    <String, dynamic>{
      'server_time': instance.serverTime.toIso8601String(),
      'notices': instance.notices,
    };

_NoticeDto _$NoticeDtoFromJson(Map<String, dynamic> json) => _NoticeDto(
  id: json['id'] as String,
  category: $enumDecode(
    _$NoticeCategoryEnumMap,
    json['category'],
    unknownValue: NoticeCategory.general,
  ),
  titleEn: json['title_en'] as String,
  titleBn: json['title_bn'] as String,
  bodyEn: json['body_en'] as String,
  bodyBn: json['body_bn'] as String,
  publishedAt: DateTime.parse(json['published_at'] as String),
  isRead: json['is_read'] as bool,
  link: json['link'] == null ? null : Uri.parse(json['link'] as String),
);

Map<String, dynamic> _$NoticeDtoToJson(_NoticeDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category': _$NoticeCategoryEnumMap[instance.category]!,
      'title_en': instance.titleEn,
      'title_bn': instance.titleBn,
      'body_en': instance.bodyEn,
      'body_bn': instance.bodyBn,
      'published_at': instance.publishedAt.toIso8601String(),
      'is_read': instance.isRead,
      'link': instance.link?.toString(),
    };

const _$NoticeCategoryEnumMap = {
  NoticeCategory.exams: 'exams',
  NoticeCategory.classes: 'classes',
  NoticeCategory.general: 'general',
};
