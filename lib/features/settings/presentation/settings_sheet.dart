import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_tokens.dart';
import '../../../core/debug/fault_switch.dart';
import '../../../core/l10n/locale_keys.g.dart';
import 'theme_mode_controller.dart';

Future<void> showSettingsSheet(
  BuildContext context, {
  required VoidCallback onReload,
}) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (context) => SettingsSheet(onReload: onReload),
);

/// Language, theme and, for demos, the switches that make a request fail.
class SettingsSheet extends ConsumerWidget {
  const SettingsSheet({super.key, required this.onReload});

  final VoidCallback onReload;

  @override
  Widget build(BuildContext context, WidgetRef ref) => SingleChildScrollView(
    padding: const EdgeInsets.fromLTRB(Gap.lg, 0, Gap.lg, Gap.xl),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Heading(context.tr(LocaleKeys.settings_language)),
        SegmentedButton<String>(
          showSelectedIcon: false,
          segments: [
            ButtonSegment(
              value: 'en',
              label: Text(context.tr(LocaleKeys.settings_english)),
            ),
            ButtonSegment(
              value: 'bn',
              label: Text(context.tr(LocaleKeys.settings_bangla)),
            ),
          ],
          selected: {context.locale.languageCode},
          onSelectionChanged: (picked) =>
              context.setLocale(Locale(picked.single)),
        ),
        _Heading(context.tr(LocaleKeys.settings_theme)),
        SegmentedButton<ThemeMode>(
          showSelectedIcon: false,
          segments: [
            for (final (mode, key) in const [
              (ThemeMode.system, LocaleKeys.settings_theme_system),
              (ThemeMode.light, LocaleKeys.settings_theme_light),
              (ThemeMode.dark, LocaleKeys.settings_theme_dark),
            ])
              ButtonSegment(value: mode, label: Text(context.tr(key))),
          ],
          selected: {ref.watch(themeModeControllerProvider)},
          onSelectionChanged: (picked) => ref
              .read(themeModeControllerProvider.notifier)
              .select(picked.single),
        ),
        if (debugToolsEnabled) _DebugTools(onReload: onReload),
      ],
    ),
  );
}

class _DebugTools extends ConsumerWidget {
  const _DebugTools({required this.onReload});

  final VoidCallback onReload;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final faults = ref.watch(faultSwitchProvider);
    final controller = ref.read(faultSwitchProvider.notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Heading(context.tr(LocaleKeys.settings_debug)),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(context.tr(LocaleKeys.settings_fail_load)),
          subtitle: Text(context.tr(LocaleKeys.settings_fail_load_hint)),
          value: faults.failNextLoad,
          onChanged: controller.armLoad,
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(context.tr(LocaleKeys.settings_fail_save)),
          subtitle: Text(context.tr(LocaleKeys.settings_fail_save_hint)),
          value: faults.failNextSave,
          onChanged: controller.armSave,
        ),
        const SizedBox(height: Gap.sm),
        OutlinedButton(
          style: OutlinedButton.styleFrom(
            foregroundColor: NoticeColors.of(context).accentText,
          ),
          onPressed: () {
            Navigator.of(context).pop();
            onReload();
          },
          child: Text(context.tr(LocaleKeys.settings_reload)),
        ),
      ],
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: Gap.lg, bottom: Gap.sm),
    child: Text(text, style: Theme.of(context).textTheme.titleSmall),
  );
}
