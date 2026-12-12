import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import 'read_flag_store.dart';

typedef Json = Map<String, dynamic>;

/// A fake server that sits where Dio would normally open a socket.
///
/// It owns the read flags: in memory while the app runs, and in
/// [ReadFlagStore] so they survive a restart.
class MockNoticeAdapter implements HttpClientAdapter {
  MockNoticeAdapter({
    required this._loadJson,
    required this._store,
    required this._isOnline,
    required this._takeLoadFault,
    required this._takeSaveFault,
    this._loadDelay = const Duration(seconds: 5),
    this._saveDelay = const Duration(milliseconds: 500),
    this._now = DateTime.now,
  });

  final Future<String> Function() _loadJson;
  final ReadFlagStore _store;
  final Future<bool> Function() _isOnline;
  final bool Function() _takeLoadFault;
  final bool Function() _takeSaveFault;
  final Duration _loadDelay;
  final Duration _saveDelay;
  final DateTime Function() _now;

  late final Future<List<Json>> _notices = _readNotices();
  late final Map<String, bool> _readFlags = _store.load();

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final isLoad = options.method == 'GET';

    // No connection: fail soon instead of making the student wait 5 seconds.
    if (!await _isOnline()) {
      await Future<void>.delayed(_saveDelay);
      throw _offline(options);
    }
    await Future<void>.delayed(isLoad ? _loadDelay : _saveDelay);
    // The connection may also drop while the request is on its way.
    if (!await _isOnline()) throw _offline(options);

    if (isLoad ? _takeLoadFault() : _takeSaveFault()) {
      return _reply(500, {'error': 'debug_fault'});
    }

    return switch ((options.method, options.uri.pathSegments)) {
      ('GET', ['notices']) => _getNotices(
        unreadOnly: options.uri.queryParameters['filter'] == 'unread',
      ),
      ('POST', ['notices', 'read-all']) => _readAll(),
      ('POST', ['notices', final id, 'read']) => _setRead(id, true),
      // Not in the brief's table. Added for the "swipe to mark unread" bonus.
      ('POST', ['notices', final id, 'unread']) => _setRead(id, false),
      _ => _reply(404, {'error': 'not_found'}),
    };
  }

  @override
  void close({bool force = false}) {}

  Future<ResponseBody> _getNotices({required bool unreadOnly}) async {
    final notices = await _currentNotices();
    return _reply(200, {
      'server_time': _now().toUtc().toIso8601String(),
      'notices': [
        // EMPTY STATE: comment out the next two lines, then hot restart.
        for (final notice in notices)
          if (!unreadOnly || notice['is_read'] == false) notice,
      ],
    });
  }

  Future<ResponseBody> _setRead(String id, bool isRead) async {
    final notices = await _notices;
    if (!notices.any((notice) => notice['id'] == id)) {
      return _reply(404, {'error': 'not_found'});
    }
    await _saveFlags({id: isRead});
    return _reply(200, {'id': id, 'is_read': isRead});
  }

  Future<ResponseBody> _readAll() async {
    final unread = [
      for (final notice in await _currentNotices())
        if (notice['is_read'] == false) notice['id'] as String,
    ];
    await _saveFlags({for (final id in unread) id: true});
    return _reply(200, {'updated': unread.length});
  }

  /// Memory first, so two saves at once cannot write over each other. If the
  /// disk write fails, memory is put back and the request fails.
  Future<void> _saveFlags(Map<String, bool> changes) async {
    final before = Map.of(_readFlags);
    _readFlags.addAll(changes);
    try {
      await _store.save(_readFlags);
    } catch (_) {
      for (final id in changes.keys) {
        final old = before[id];
        old == null ? _readFlags.remove(id) : _readFlags[id] = old;
      }
      rethrow;
    }
  }

  Future<List<Json>> _currentNotices() async => [
    for (final notice in await _notices)
      {...notice, 'is_read': _readFlags[notice['id']] ?? notice['is_read']},
  ];

  /// Reads the JSON file once and sorts it newest first.
  Future<List<Json>> _readNotices() async {
    final now = _now();
    final file = jsonDecode(await _loadJson()) as Json;
    return [
      for (final row in (file['notices'] as List<dynamic>).cast<Json>())
        {...row, 'published_at': _publishedAt(row, now)}..remove('days_ago'),
    ]..sort(
      (a, b) =>
          (b['published_at'] as String).compareTo(a['published_at'] as String),
    );
  }

  /// The starter data only has a time of day ("09:45:00"). A real server sends
  /// full timestamps, so the mock adds the date: the last time that clock time
  /// passed, or `days_ago` days back for the notices added to reach 12.
  static String _publishedAt(Json row, DateTime now) {
    final [hour, minute, second] = (row['published_at'] as String)
        .split(':')
        .map(int.parse)
        .toList();
    final daysAgo = row['days_ago'] as int? ?? 0;
    DateTime at(int days) =>
        DateTime(now.year, now.month, now.day - days, hour, minute, second);
    final published = at(daysAgo).isAfter(now) ? at(daysAgo + 1) : at(daysAgo);
    return published.toUtc().toIso8601String();
  }

  static DioException _offline(RequestOptions options) =>
      DioException.connectionError(
        requestOptions: options,
        reason: 'No internet connection',
      );

  static ResponseBody _reply(int status, Json body) => ResponseBody.fromString(
    jsonEncode(body),
    status,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );
}
