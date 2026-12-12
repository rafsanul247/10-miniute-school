import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settings_repository.g.dart';

/// The language is not here because easy_localization saves it on its own.
abstract interface class SettingsRepository {
  ThemeMode loadThemeMode();

  Future<void> saveThemeMode(ThemeMode mode);
}

@Riverpod(keepAlive: true)
SettingsRepository settingsRepository(Ref ref) =>
    throw UnimplementedError('Override settingsRepositoryProvider');
