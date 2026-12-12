import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'notice.dart';

part 'notice_repository.g.dart';

/// Every method throws [NoticeException] on failure and nothing else.
abstract interface class NoticeRepository {
  Future<NoticeFeed> fetchNotices();

  Future<void> setRead(String id, {required bool isRead});

  Future<void> markAllRead();
}

/// The cause is kept for logs. It is never shown to the student.
class NoticeException implements Exception {
  const NoticeException(this.cause);

  final Object cause;

  @override
  String toString() => 'NoticeException: $cause';
}

/// Declared here without an implementation so presentation code can depend on
/// the contract alone. `main.dart` supplies the real one from the data layer.
@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) =>
    throw UnimplementedError('Override noticeRepositoryProvider');
