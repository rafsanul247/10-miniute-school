import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/settings_repository.dart';

part 'theme_mode_controller.g.dart';

@Riverpod(keepAlive: true)
class ThemeModeController extends _$ThemeModeController {
  @override
  ThemeMode build() => ref.watch(settingsRepositoryProvider).loadThemeMode();

  Future<void> select(ThemeMode mode) {
    state = mode;
    return ref.read(settingsRepositoryProvider).saveThemeMode(mode);
  }
}
