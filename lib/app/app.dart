import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/l10n/locale_keys.g.dart';
import '../features/settings/presentation/theme_mode_controller.dart';
import 'router.dart';
import 'theme/app_theme.dart';

class NoticeApp extends ConsumerWidget {
  const NoticeApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp.router(
    onGenerateTitle: (context) => context.tr(LocaleKeys.app_title),
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light,
    darkTheme: AppTheme.dark,
    themeMode: ref.watch(themeModeControllerProvider),
    routerConfig: ref.watch(routerProvider),
    locale: context.locale,
    supportedLocales: context.supportedLocales,
    localizationsDelegates: [
      // easy_localization still ships the delegates of the old built-in
      // Material library; material_ui needs its own.
      ...GlobalMaterialLocalizations.delegates,
      ...context.localizationDelegates,
    ],
  );
}
