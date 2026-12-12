import 'package:material_ui/material_ui.dart';

import 'app_tokens.dart';

// The palette suggested in the brief.
const _cyan = Color(0xFF0891B2);
const _mist = Color(0xFFE6F6FA);
const _ink = Color(0xFF0F2530);
const _red = Color(0xFFE5484D);

abstract final class AppTheme {
  static final light = _build(
    ColorScheme.fromSeed(seedColor: _cyan).copyWith(
      primary: _cyan,
      onPrimary: Colors.white,
      error: _red,
      surface: Colors.white,
      onSurface: _ink,
      onSurfaceVariant: const Color(0xFF4A6371),
      outline: const Color(0xFF7B919D),
      outlineVariant: const Color(0xFFD8E3E8),
      surfaceContainer: Colors.white,
      inverseSurface: _ink,
      onInverseSurface: _mist,
    ),
    const NoticeColors(
      accentText: Color(0xFF0E7490),
      readText: Color(0xFF637A87),
      iconTile: Color(0xFFD3EEF5),
      readIconTile: Color(0xFFF0F4F6),
      skeleton: Color(0xFFDFE8EC),
      errorTile: Color(0xFFFCE4E4),
      snackAction: Color(0xFFFFB75E),
    ),
  );

  static final dark = _build(
    ColorScheme.fromSeed(
      seedColor: _cyan,
      brightness: Brightness.dark,
    ).copyWith(
      primary: _cyan,
      onPrimary: Colors.white,
      error: const Color(0xFFFF8589),
      surface: const Color(0xFF0A1A22),
      onSurface: _mist,
      onSurfaceVariant: const Color(0xFFA9C0CB),
      outline: const Color(0xFF6C8795),
      outlineVariant: const Color(0xFF23404E),
      surfaceContainer: _ink,
      inverseSurface: const Color(0xFF1D3B49),
      onInverseSurface: _mist,
    ),
    const NoticeColors(
      accentText: Color(0xFF4CC9E4),
      readText: Color(0xFF8CA5B1),
      iconTile: Color(0xFF14485A),
      readIconTile: Color(0xFF152F3B),
      skeleton: Color(0xFF1C3642),
      errorTile: Color(0xFF47272C),
      snackAction: Color(0xFFFFB75E),
    ),
  );

  static ThemeData _build(ColorScheme scheme, NoticeColors colors) {
    final base = ThemeData(colorScheme: scheme);
    final text = base.textTheme;
    return base.copyWith(
      scaffoldBackgroundColor: scheme.surface,
      extensions: [colors],
      textTheme: text.copyWith(
        titleLarge: text.titleLarge?.copyWith(fontWeight: FontWeight.w700),
        titleMedium: text.titleMedium?.copyWith(fontWeight: FontWeight.w700),
      ),
      appBarTheme: AppBarThemeData(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleSpacing: Gap.lg,
      ),
      chipTheme: ChipThemeData(
        showCheckmark: false,
        shape: const StadiumBorder(),
        side: WidgetStateBorderSide.resolveWith(
          (states) => BorderSide(
            color: states.contains(WidgetState.selected)
                ? scheme.primary
                : scheme.outline,
          ),
        ),
        color: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? scheme.primary
              : Colors.transparent,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colors.accentText,
          textStyle: text.labelLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          foregroundColor: colors.accentText,
          selectedBackgroundColor: scheme.primary,
          selectedForegroundColor: scheme.onPrimary,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: text.bodyMedium?.copyWith(
          color: scheme.onInverseSurface,
        ),
        actionTextColor: colors.snackAction,
        shape: const RoundedRectangleBorder(borderRadius: Corner.tile),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surfaceContainer,
        showDragHandle: true,
      ),
    );
  }
}
