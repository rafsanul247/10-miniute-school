import 'package:dio/dio.dart';

import '../domain/notice.dart';
import '../domain/notice_repository.dart';
import 'notice_dto.dart';

/// Plain Dio calls. It has no idea the server is a mock.
class NoticeRepositoryImpl implements NoticeRepository {
  const NoticeRepositoryImpl(this._dio);

  final Dio _dio;

  @override
  Future<NoticeFeed> fetchNotices() => _guard(() async {
    final response = await _dio.get<Map<String, dynamic>>('/notices');
    return NoticeFeedDto.fromJson(response.data!).toDomain();
  });

  @override
  Future<void> setRead(String id, {required bool isRead}) => _guard(
    () => _dio.post<void>('/notices/$id/${isRead ? 'read' : 'unread'}'),
  );

  @override
  Future<void> markAllRead() =>
      _guard(() => _dio.post<void>('/notices/read-all'));

  /// Turns anything that goes wrong, including a malformed body, into the one
  /// exception the rest of the app knows about.
  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(NoticeException(error), stackTrace);
    }
  }
}
