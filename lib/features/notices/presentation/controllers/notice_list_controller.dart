import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/notice.dart';
import '../../domain/notice_filter.dart';

part 'notice_list_controller.freezed.dart';
part 'notice_list_controller.g.dart';

/// What the student picked on screen: the filter and the open card.
@freezed
abstract class NoticeListView with _$NoticeListView {
  const NoticeListView._();

  const factory NoticeListView({
    @Default(NoticeFilter.all) NoticeFilter filter,
    String? openId,
  }) = _NoticeListView;

  /// Opening a notice marks it read at once. Without the [openId] check it
  /// would vanish from the Unread filter while the student is reading it.
  List<Notice> visible(List<Notice> notices) => [
    for (final notice in notices)
      if (filter.matches(notice) || notice.id == openId) notice,
  ];
}

@riverpod
class NoticeListController extends _$NoticeListController {
  @override
  NoticeListView build() => const NoticeListView();

  void selectFilter(NoticeFilter filter) =>
      state = NoticeListView(filter: filter);

  /// Returns true when the tap opened the notice.
  bool toggle(String id) {
    final opens = state.openId != id;
    state = state.copyWith(openId: opens ? id : null);
    return opens;
  }
}
