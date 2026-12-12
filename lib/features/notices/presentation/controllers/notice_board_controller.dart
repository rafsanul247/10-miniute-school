import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/notice_board.dart';
import '../../domain/notice_repository.dart';

part 'notice_board_controller.g.dart';

/// [ignored] means there was nothing to do: a double tap, or already in the
/// wanted state. The screen stays quiet in that case.
enum SaveResult { saved, failed, ignored }

@riverpod
class NoticeBoardController extends _$NoticeBoardController {
  NoticeRepository get _repository => ref.read(noticeRepositoryProvider);

  @override
  Future<NoticeBoard> build() async =>
      NoticeBoard(confirmed: await _repository.fetchNotices());

  /// Starts over with skeletons. Used by Retry on the error view.
  void reload() => ref.invalidateSelf();

  /// Pull to refresh. The current list stays on screen, also when this fails.
  Future<bool> refresh() async {
    try {
      final feed = await _repository.fetchNotices();
      _update((board) => board.copyWith(confirmed: feed));
      return true;
    } on NoticeException {
      return false;
    }
  }

  Future<SaveResult> setRead(String id, {required bool isRead}) async {
    final board = state.value;
    if (board == null || board.isSaving(id)) return SaveResult.ignored;
    final changes = board.notices.any(
      (notice) => notice.id == id && notice.isRead != isRead,
    );
    if (!changes) return SaveResult.ignored;

    return _save(
      PendingSave(ids: {id}, isRead: isRead),
      () => _repository.setRead(id, isRead: isRead),
    );
  }

  Future<SaveResult> markAllRead() async {
    final board = state.value;
    if (board == null || board.unreadCount == 0) return SaveResult.ignored;

    return _save(
      PendingSave(ids: board.idsToMarkRead, isRead: true),
      _repository.markAllRead,
    );
  }

  /// Shows the change first, then sends it. Success confirms it and failure
  /// drops it, which puts the old value back.
  Future<SaveResult> _save(
    PendingSave save,
    Future<void> Function() send,
  ) async {
    _update((board) => board.begin(save));
    try {
      await send();
      _update((board) => board.commit(save));
      return SaveResult.saved;
    } on NoticeException {
      _update((board) => board.rollBack(save));
      return SaveResult.failed;
    }
  }

  /// Skipped while a full reload is running, because its answer replaces the
  /// whole board anyway.
  void _update(NoticeBoard Function(NoticeBoard board) change) {
    if (!ref.mounted || state.isLoading) return;
    final board = state.value;
    if (board != null) state = AsyncData(change(board));
  }
}
