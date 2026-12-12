import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/debug/fault_switch.dart';
import '../domain/notice_repository.dart';
import 'mock/mock_notice_adapter.dart';
import 'mock/read_flag_store.dart';
import 'notice_repository_impl.dart';

/// Wires the data layer together. Only `main.dart` calls this.
///
/// To go live: change the base URL and remove the mock adapter.
NoticeRepository createNoticeRepository(Ref ref, SharedPreferences prefs) {
  final faults = ref.watch(faultSwitchProvider.notifier);
  final dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.invalid'))
    ..httpClientAdapter = MockNoticeAdapter(
      loadJson: () => rootBundle.loadString('assets/mock/notices.json'),
      store: ReadFlagStore(prefs),
      isOnline: _isOnline,
      takeLoadFault: faults.takeLoad,
      takeSaveFault: faults.takeSave,
    );
  ref.onDispose(dio.close);
  return NoticeRepositoryImpl(dio);
}

/// The mock never touches the network, so it asks the phone instead. This is
/// what makes "turn off the internet" show the error state.
Future<bool> _isOnline() async {
  final connections = await Connectivity().checkConnectivity();
  return !connections.contains(ConnectivityResult.none);
}
