import 'package:freezed_annotation/freezed_annotation.dart';

import 'notice.dart';

part 'notice_board.freezed.dart';

/// A read/unread change that is on screen but not yet confirmed by the server.
@freezed
abstract class PendingSave with _$PendingSave {
  const factory PendingSave({required Set<String> ids, required bool isRead}) =
      _PendingSave;
}

/// What the server has confirmed, plus the saves still in flight on top.
///
/// The screen shows [notices], which is the two combined. That makes rollback
/// trivial: drop the pending save and the confirmed value shows through again.
/// No snapshot is restored, so a failed save can never undo a different save
/// or a refresh that happened in the meantime.
@freezed
abstract class NoticeBoard with _$NoticeBoard {
  const NoticeBoard._();

  const factory NoticeBoard({
    required NoticeFeed confirmed,
    @Default(<PendingSave>[]) List<PendingSave> pending,
  }) = _NoticeBoard;

  List<Notice> get notices => [
    for (final notice in confirmed.notices)
      pending.fold(
        notice,
        (shown, save) => save.ids.contains(shown.id)
            ? shown.copyWith(isRead: save.isRead)
            : shown,
      ),
  ];

  int get unreadCount => notices.where((notice) => !notice.isRead).length;

  bool isSaving(String id) => pending.any((save) => save.ids.contains(id));

  /// Everything "Mark all read" must cover. It includes notices that only look
  /// read because their own save is still in flight and may yet fail.
  Set<String> get idsToMarkRead => {
    for (final notice in [...confirmed.notices, ...notices])
      if (!notice.isRead) notice.id,
  };

  NoticeBoard begin(PendingSave save) => copyWith(pending: [...pending, save]);

  NoticeBoard commit(PendingSave save) => rollBack(save).copyWith(
    confirmed: confirmed.copyWith(
      notices: [
        for (final notice in confirmed.notices)
          save.ids.contains(notice.id)
              ? notice.copyWith(isRead: save.isRead)
              : notice,
      ],
    ),
  );

  NoticeBoard rollBack(PendingSave save) =>
      copyWith(pending: [...pending]..remove(save));
}
