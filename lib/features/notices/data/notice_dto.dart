import 'package:freezed_annotation/freezed_annotation.dart';

import '../domain/notice.dart';

part 'notice_dto.freezed.dart';
part 'notice_dto.g.dart';

@freezed
abstract class NoticeFeedDto with _$NoticeFeedDto {
  const NoticeFeedDto._();

  const factory NoticeFeedDto({
    @JsonKey(name: 'server_time') required DateTime serverTime,
    required List<NoticeDto> notices,
  }) = _NoticeFeedDto;

  factory NoticeFeedDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeFeedDtoFromJson(json);

  NoticeFeed toDomain() => NoticeFeed(
    serverTime: serverTime.toLocal(),
    notices: [for (final notice in notices) notice.toDomain()],
  );
}

@freezed
abstract class NoticeDto with _$NoticeDto {
  const NoticeDto._();

  const factory NoticeDto({
    required String id,
    // A category this app version does not know yet still shows up.
    @JsonKey(unknownEnumValue: NoticeCategory.general)
    required NoticeCategory category,
    @JsonKey(name: 'title_en') required String titleEn,
    @JsonKey(name: 'title_bn') required String titleBn,
    @JsonKey(name: 'body_en') required String bodyEn,
    @JsonKey(name: 'body_bn') required String bodyBn,
    @JsonKey(name: 'published_at') required DateTime publishedAt,
    @JsonKey(name: 'is_read') required bool isRead,
    Uri? link,
  }) = _NoticeDto;

  factory NoticeDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeDtoFromJson(json);

  Notice toDomain() => Notice(
    id: id,
    category: category,
    titleEn: titleEn,
    titleBn: titleBn,
    bodyEn: bodyEn,
    bodyBn: bodyBn,
    publishedAt: publishedAt.toLocal(),
    isRead: isRead,
    link: link,
  );
}
