import 'notice.dart';

/// The single row of filter chips. One is active at a time, as in the wireframe.
enum NoticeFilter {
  all,
  unread,
  exams(NoticeCategory.exams),
  classes(NoticeCategory.classes),
  general(NoticeCategory.general);

  const NoticeFilter([this.category]);

  final NoticeCategory? category;

  bool matches(Notice notice) => switch (this) {
    all => true,
    unread => !notice.isRead,
    _ => notice.category == category,
  };
}
