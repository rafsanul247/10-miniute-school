import 'dart:io';

import 'package:dio/dio.dart';
import 'package:notice_101/features/notices/data/mock/mock_notice_adapter.dart';
import 'package:notice_101/features/notices/data/mock/read_flag_store.dart';
import 'package:notice_101/features/notices/data/notice_repository_impl.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The real mock API and JSON file, with the phone parts under test control.
class MockServer {
  MockServer(
    SharedPreferences prefs, {
    Duration loadDelay = Duration.zero,
    Duration saveDelay = Duration.zero,
    DateTime? now,
  }) {
    dio.httpClientAdapter = MockNoticeAdapter(
      loadJson: () async => File('assets/mock/notices.json').readAsStringSync(),
      store: ReadFlagStore(prefs),
      isOnline: () async => online,
      takeLoadFault: () => _take(() => failLoad, () => failLoad = false),
      takeSaveFault: () => _take(() => failSave, () => failSave = false),
      loadDelay: loadDelay,
      saveDelay: saveDelay,
      now: () => now ?? DateTime(2026, 3, 18, 20),
    );
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          calls.add('${options.method} ${options.path}');
          handler.next(options);
        },
      ),
    );
  }

  final dio = Dio(BaseOptions(baseUrl: 'https://mock.invalid'));
  final calls = <String>[];
  bool online = true;
  bool failLoad = false;
  bool failSave = false;

  late final repository = NoticeRepositoryImpl(dio);

  static bool _take(bool Function() armed, void Function() disarm) {
    final result = armed();
    if (result) disarm();
    return result;
  }
}
