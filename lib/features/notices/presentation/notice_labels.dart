import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/locale_keys.g.dart';
import '../domain/notice.dart';
import '../domain/notice_filter.dart';

extension NoticeCategoryLabel on NoticeCategory {
  String get label => switch (this) {
    NoticeCategory.exams => LocaleKeys.category_exams,
    NoticeCategory.classes => LocaleKeys.category_classes,
    NoticeCategory.general => LocaleKeys.category_general,
  }.tr();

  IconData icon({required bool isRead}) => switch (this) {
    NoticeCategory.exams => isRead ? Icons.campaign_outlined : Icons.campaign,
    NoticeCategory.classes => isRead ? Icons.videocam_outlined : Icons.videocam,
    NoticeCategory.general =>
      isRead ? Icons.description_outlined : Icons.description,
  };
}

extension NoticeFilterLabel on NoticeFilter {
  String get label => switch (this) {
    NoticeFilter.all => LocaleKeys.filter_all.tr(),
    NoticeFilter.unread => LocaleKeys.filter_unread.tr(),
    _ => category!.label,
  };
}

/// Formats a count with Bangla digits in Bangla.
String localNumber(int value, String languageCode) =>
    NumberFormat.decimalPattern(languageCode).format(value);

/// "5 min ago", "2 h ago", "Yesterday", "Mon", then "5 Dec".
String noticeTimeLabel(
  DateTime published, {
  required DateTime now,
  required String languageCode,
}) {
  final age = now.difference(published);
  if (age.inMinutes < 1) return LocaleKeys.time_just_now.tr();
  if (age.inHours < 1) {
    return LocaleKeys.time_minutes_ago.tr(
      args: [localNumber(age.inMinutes, languageCode)],
    );
  }

  // Calendar days, not 24-hour blocks: last night is "Yesterday" this morning.
  // UTC dates so a daylight-saving change cannot shorten a day.
  final days = DateTime.utc(now.year, now.month, now.day)
      .difference(DateTime.utc(published.year, published.month, published.day))
      .inDays;
  if (days == 0) {
    return LocaleKeys.time_hours_ago.tr(
      args: [localNumber(age.inHours, languageCode)],
    );
  }
  if (days == 1) return LocaleKeys.time_yesterday.tr();
  if (days < 7) return DateFormat.E(languageCode).format(published);
  return DateFormat('d MMM', languageCode).format(published);
}
