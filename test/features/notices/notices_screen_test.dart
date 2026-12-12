import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/app/app.dart';
import 'package:notice_101/features/notices/domain/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_skeletons.dart';
import 'package:notice_101/features/settings/data/settings_repository_impl.dart';
import 'package:notice_101/features/settings/domain/settings_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../support/mock_server.dart';

class _FileLoader extends AssetLoader {
  const _FileLoader();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async =>
      jsonDecode(File('$path/${locale.languageCode}.json').readAsStringSync())
          as Map<String, dynamic>;
}

const _examBody =
    'Model Test 2 starts tomorrow at 10 AM. Be ready 10 minutes early.';

void main() {
  late MockServer server;

  Future<void> pumpApp(
    WidgetTester tester, {
    Locale locale = const Locale('en'),
    bool online = true,
    double textScale = 1,
  }) async {
    tester.view
      ..physicalSize = const Size(360, 760)
      ..devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    SharedPreferences.setMockInitialValues({});
    EasyLocalization.logger.enableBuildModes = [];
    await EasyLocalization.ensureInitialized();
    final prefs = await SharedPreferences.getInstance();
    server = MockServer(
      prefs,
      loadDelay: const Duration(seconds: 5),
      saveDelay: const Duration(milliseconds: 500),
    )..online = online;

    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: [
          noticeRepositoryProvider.overrideWithValue(server.repository),
          settingsRepositoryProvider.overrideWithValue(
            SettingsRepositoryImpl(prefs),
          ),
        ],
        child: EasyLocalization(
          supportedLocales: const [Locale('en'), Locale('bn')],
          path: 'assets/translations',
          startLocale: locale,
          assetLoader: const _FileLoader(),
          child: const NoticeApp(),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
  }

  Future<void> load(WidgetTester tester) async {
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  }

  Finder badge(String count) =>
      find.descendant(of: find.byType(Badge), matching: find.text(count));

  testWidgets('skeletons stay for the full 5 seconds', (tester) async {
    await pumpApp(tester);
    expect(find.byType(NoticeSkeletons), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 4900));
    expect(find.byType(NoticeSkeletons), findsOneWidget);
    await load(tester);
    expect(find.byType(NoticeSkeletons), findsNothing);
    expect(badge('6'), findsOneWidget);
  });

  testWidgets('opening a notice expands it and counts down', (tester) async {
    await pumpApp(tester);
    await load(tester);
    expect(find.text(_examBody), findsNothing);

    await tester.tap(find.text('Exam reminder'));
    await tester.pump();
    expect(badge('5'), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text(_examBody), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('a quick double tap opens once and saves once', (tester) async {
    await pumpApp(tester);
    await load(tester);
    await tester.tap(find.text('Exam reminder'));
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tap(find.text('Exam reminder'));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(_examBody), findsOneWidget);
    expect(server.calls.where((call) => call.startsWith('POST')), [
      'POST /notices/n_003/read',
    ]);
  });

  testWidgets('a failed save rolls back and Retry works', (tester) async {
    await pumpApp(tester);
    await load(tester);
    server.failSave = true;
    await tester.tap(find.text('Exam reminder'));
    await tester.pump();
    expect(badge('5'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();
    expect(badge('6'), findsOneWidget);
    expect(find.text("Couldn't mark as read"), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();
    expect(badge('5'), findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('offline shows the error view and Retry recovers', (
    tester,
  ) async {
    await pumpApp(tester, online: false);
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();
    expect(find.text("Couldn't load notices"), findsOneWidget);

    server.online = true;
    await tester.tap(find.text('Retry'));
    await tester.pump();
    expect(find.byType(NoticeSkeletons), findsOneWidget);
    await load(tester);
    expect(find.byType(NoticeCard), findsWidgets);
  });

  testWidgets('a failed pull to refresh keeps the list', (tester) async {
    await pumpApp(tester);
    await load(tester);
    server.failLoad = true;
    await tester.fling(
      find.text('Live class recording available'),
      const Offset(0, 400),
      1000,
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(find.text("Couldn't refresh notices"), findsOneWidget);
    expect(find.byType(NoticeCard), findsWidgets);
  });

  testWidgets('Unread keeps the open notice, then is all caught up', (
    tester,
  ) async {
    await pumpApp(tester);
    await load(tester);
    await tester.tap(find.widgetWithText(ChoiceChip, 'Unread'));
    await tester.pumpAndSettle();
    expect(find.text('Holiday notice'), findsNothing);

    await tester.tap(find.text('Exam reminder'));
    await tester.pumpAndSettle();
    expect(find.text(_examBody), findsOneWidget);

    await tester.tap(find.text('Exam reminder'));
    await tester.pumpAndSettle();
    expect(find.text('Exam reminder'), findsNothing);

    await tester.tap(find.text('Mark all read'));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();
    expect(find.text("You're all caught up"), findsOneWidget);
    expect(find.byType(Badge), findsNothing);
  });

  testWidgets('category chips filter the list', (tester) async {
    await pumpApp(tester);
    await load(tester);
    await tester.tap(find.widgetWithText(ChoiceChip, 'Exams'));
    await tester.pumpAndSettle();
    expect(find.byType(NoticeCard), findsNWidgets(4));
  });

  testWidgets('swipe flips read and unread, with undo', (tester) async {
    await pumpApp(tester);
    await load(tester);
    Future<void> settleSave() async {
      await tester.pumpAndSettle();
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pumpAndSettle();
    }

    final readNotice = find.text('Live class recording available');
    await tester.drag(readNotice, const Offset(300, 0));
    await settleSave();
    expect(badge('7'), findsOneWidget);
    expect(readNotice, findsOneWidget);

    await tester.tap(find.text('Undo'));
    await settleSave();
    expect(badge('6'), findsOneWidget);

    // In the Unread filter the swiped card leaves the list straight away.
    await tester.tap(find.widgetWithText(ChoiceChip, 'Unread'));
    await tester.pumpAndSettle();
    await tester.drag(find.text('Exam reminder'), const Offset(-300, 0));
    await settleSave();
    expect(find.text('Exam reminder'), findsNothing);
    expect(find.text('Marked as read'), findsOneWidget);
  });

  testWidgets('Bangla shows translated notices and digits', (tester) async {
    await pumpApp(tester, locale: const Locale('bn'));
    await load(tester);
    expect(find.text('পরীক্ষার অনুস্মারক'), findsOneWidget);
    expect(badge('৬'), findsOneWidget);
    expect(find.textContaining('৩ ঘণ্টা আগে'), findsOneWidget);
  });

  testWidgets('settings sheet switches language', (tester) async {
    await pumpApp(tester);
    await load(tester);
    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.text('বাংলা'));
    await tester.pumpAndSettle();
    expect(find.text('ভাষা'), findsOneWidget);
    await tester.tapAt(const Offset(180, 20));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(ChoiceChip, 'অপঠিত'), findsOneWidget);
  });

  testWidgets('large text does not overflow', (tester) async {
    await pumpApp(tester, locale: const Locale('bn'), textScale: 2);
    await load(tester);
    expect(tester.takeException(), isNull);
    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
