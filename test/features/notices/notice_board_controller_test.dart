import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/domain/notice.dart';
import 'package:notice_101/features/notices/domain/notice_board.dart';
import 'package:notice_101/features/notices/domain/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/controllers/notice_board_controller.dart';

/// Every save waits until the test completes or fails it.
class _ManualRepository implements NoticeRepository {
  final saves = <Completer<void>>[];
  List<Notice> notices = [_notice('a'), _notice('b'), _notice('c', read: true)];

  Future<void> _wait() {
    saves.add(Completer<void>());
    return saves.last.future;
  }

  @override
  Future<NoticeFeed> fetchNotices() async =>
      NoticeFeed(serverTime: DateTime(2026), notices: notices);

  @override
  Future<void> setRead(String id, {required bool isRead}) => _wait();

  @override
  Future<void> markAllRead() => _wait();
}

Notice _notice(String id, {bool read = false}) => Notice(
  id: id,
  category: NoticeCategory.general,
  titleEn: id,
  titleBn: id,
  bodyEn: id,
  bodyBn: id,
  publishedAt: DateTime(2026),
  isRead: read,
);

void main() {
  const failure = NoticeException('test');
  late _ManualRepository repository;
  late ProviderContainer container;
  late NoticeBoardController controller;

  setUp(() async {
    repository = _ManualRepository();
    container = ProviderContainer.test(
      overrides: [noticeRepositoryProvider.overrideWithValue(repository)],
    )..listen(noticeBoardControllerProvider, (_, _) {});
    await container.read(noticeBoardControllerProvider.future);
    controller = container.read(noticeBoardControllerProvider.notifier);
  });

  NoticeBoard board() =>
      container.read(noticeBoardControllerProvider).requireValue;
  Set<String> unread() => {
    for (final notice in board().notices)
      if (!notice.isRead) notice.id,
  };

  test('reads at once, then keeps the change', () async {
    final result = controller.setRead('a', isRead: true);
    expect(unread(), {'b'});
    repository.saves.single.complete();
    expect(await result, SaveResult.saved);
    expect(unread(), {'b'});
    expect(board().pending, isEmpty);
  });

  test('a failed save makes the notice unread again', () async {
    final result = controller.setRead('a', isRead: true);
    repository.saves.single.completeError(failure);
    expect(await result, SaveResult.failed);
    expect(unread(), {'a', 'b'});
  });

  test('a double tap sends one request', () async {
    final first = controller.setRead('a', isRead: true);
    expect(await controller.setRead('a', isRead: true), SaveResult.ignored);
    repository.saves.single.complete();
    await first;
    expect(await controller.setRead('a', isRead: true), SaveResult.ignored);
    expect(repository.saves, hasLength(1));
  });

  test('a second "mark all read" tap is ignored', () async {
    final first = controller.markAllRead();
    expect(await controller.markAllRead(), SaveResult.ignored);
    repository.saves.single.complete();
    expect(await first, SaveResult.saved);
  });

  test('a failed "mark all read" restores only what it changed', () async {
    final result = controller.markAllRead();
    expect(unread(), isEmpty);
    repository.saves.single.completeError(failure);
    expect(await result, SaveResult.failed);
    expect(unread(), {'a', 'b'});
  });

  test('one failed save does not undo another', () async {
    final a = controller.setRead('a', isRead: true);
    final b = controller.setRead('b', isRead: true);
    repository.saves[1].complete();
    await b;
    repository.saves[0].completeError(failure);
    await a;
    expect(unread(), {'a'});
  });

  test('"mark all read" covers a notice whose own save then fails', () async {
    final a = controller.setRead('a', isRead: true);
    final all = controller.markAllRead();
    repository.saves[0].completeError(failure);
    await a;
    expect(unread(), isEmpty);
    repository.saves[1].complete();
    await all;
    expect(unread(), isEmpty);
  });

  test('a refresh keeps a save that is still in flight', () async {
    final a = controller.setRead('a', isRead: true);
    repository.notices = [_notice('d'), ...repository.notices];
    expect(await controller.refresh(), isTrue);
    expect(unread(), {'b', 'd'});
    repository.saves.single.completeError(failure);
    await a;
    expect(unread(), {'a', 'b', 'd'});
  });
}
