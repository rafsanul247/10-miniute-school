import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/domain/notice_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../support/mock_server.dart';

void main() {
  late SharedPreferences prefs;
  late MockServer server;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    server = MockServer(prefs);
  });

  Future<Map<String, dynamic>> get(String path) async =>
      (await server.dio.get<Map<String, dynamic>>(path)).data!;

  Future<Map<String, dynamic>> post(String path) async =>
      (await server.dio.post<Map<String, dynamic>>(path)).data!;

  test('GET /notices returns 12 notices, newest first', () async {
    final body = await get('/notices');
    expect(body['server_time'], isA<String>());
    expect(body['notices'], hasLength(12));

    final feed = await server.repository.fetchNotices();
    final times = [for (final notice in feed.notices) notice.publishedAt];
    expect(times, [...times]..sort((a, b) => b.compareTo(a)));
  });

  test('GET /notices?filter=unread returns only unread notices', () async {
    final notices = (await get('/notices?filter=unread'))['notices'] as List;
    expect(notices, hasLength(6));
    expect(notices.every((n) => (n as Map)['is_read'] == false), isTrue);
  });

  test('POST read and read-all answer as the brief describes', () async {
    expect(await post('/notices/n_001/read'), {'id': 'n_001', 'is_read': true});
    expect(await post('/notices/read-all'), {'updated': 5});
    expect((await get('/notices?filter=unread'))['notices'], isEmpty);
  });

  test('a time without a date becomes its last past occurrence', () async {
    server = MockServer(prefs, now: DateTime(2026, 3, 18, 12));
    final feed = await server.repository.fetchNotices();
    DateTime published(String id) =>
        feed.notices.singleWhere((n) => n.id == id).publishedAt;

    expect(published('n_001'), DateTime(2026, 3, 18, 9, 45));
    expect(published('n_003'), DateTime(2026, 3, 17, 16, 0, 1));
  });

  test('read flags survive a restart', () async {
    await server.repository.setRead('n_001', isRead: true);
    await server.repository.setRead('n_002', isRead: false);

    final restarted = MockServer(prefs);
    final feed = await restarted.repository.fetchNotices();
    bool isRead(String id) =>
        feed.notices.singleWhere((n) => n.id == id).isRead;
    expect(isRead('n_001'), isTrue);
    expect(isRead('n_002'), isFalse);
  });

  test('offline and debug faults surface as NoticeException', () async {
    final failure = throwsA(isA<NoticeException>());

    server.online = false;
    await expectLater(server.repository.fetchNotices(), failure);
    server
      ..online = true
      ..failSave = true;
    await expectLater(server.repository.markAllRead(), failure);
    // Only once.
    await server.repository.markAllRead();
  });
}
