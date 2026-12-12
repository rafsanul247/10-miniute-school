import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'features/notices/data/create_notice_repository.dart';
import 'features/notices/domain/notice_repository.dart';
import 'features/settings/data/settings_repository_impl.dart';
import 'features/settings/domain/settings_repository.dart';

/// The only place that knows both the contracts and their implementations.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      // Riverpod 3 retries failed providers by itself. Off, because the student
      // should see the error view and decide when to retry.
      retry: (_, _) => null,
      overrides: [
        noticeRepositoryProvider.overrideWith(
          (ref) => createNoticeRepository(ref, prefs),
        ),
        settingsRepositoryProvider.overrideWithValue(
          SettingsRepositoryImpl(prefs),
        ),
      ],
      child: EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('bn')],
        path: 'assets/translations',
        fallbackLocale: const Locale('en'),
        child: const NoticeApp(),
      ),
    ),
  );
}
