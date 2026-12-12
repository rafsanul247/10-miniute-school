import 'package:material_ui/material_ui.dart';

/// Spacing on a 4-point grid.
abstract final class Gap {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
}

abstract final class Corner {
  static const card = BorderRadius.all(Radius.circular(16));
  static const tile = BorderRadius.all(Radius.circular(12));
  static const line = BorderRadius.all(Radius.circular(6));
}

abstract final class Motion {
  static const expand = Duration(milliseconds: 220);
  static const pulse = Duration(milliseconds: 900);
  static const snackBar = Duration(seconds: 6);
}

/// Colours the standard [ColorScheme] has no slot for.
@immutable
class NoticeColors extends ThemeExtension<NoticeColors> {
  const NoticeColors({
    required this.accentText,
    required this.readText,
    required this.iconTile,
    required this.readIconTile,
    required this.skeleton,
    required this.errorTile,
    required this.snackAction,
  });

  /// The brand cyan is too light for small text on white (3.7:1), so text uses
  /// this darker step (5.4:1). Fills keep the brand colour.
  final Color accentText;

  /// Read notices fade back but stay readable (at least 4.5:1).
  final Color readText;
  final Color iconTile;
  final Color readIconTile;
  final Color skeleton;
  final Color errorTile;
  final Color snackAction;

  static NoticeColors of(BuildContext context) =>
      Theme.of(context).extension<NoticeColors>()!;

  @override
  NoticeColors copyWith({
    Color? accentText,
    Color? readText,
    Color? iconTile,
    Color? readIconTile,
    Color? skeleton,
    Color? errorTile,
    Color? snackAction,
  }) => NoticeColors(
    accentText: accentText ?? this.accentText,
    readText: readText ?? this.readText,
    iconTile: iconTile ?? this.iconTile,
    readIconTile: readIconTile ?? this.readIconTile,
    skeleton: skeleton ?? this.skeleton,
    errorTile: errorTile ?? this.errorTile,
    snackAction: snackAction ?? this.snackAction,
  );

  @override
  NoticeColors lerp(NoticeColors? other, double t) => other == null
      ? this
      : NoticeColors(
          accentText: Color.lerp(accentText, other.accentText, t)!,
          readText: Color.lerp(readText, other.readText, t)!,
          iconTile: Color.lerp(iconTile, other.iconTile, t)!,
          readIconTile: Color.lerp(readIconTile, other.readIconTile, t)!,
          skeleton: Color.lerp(skeleton, other.skeleton, t)!,
          errorTile: Color.lerp(errorTile, other.errorTile, t)!,
          snackAction: Color.lerp(snackAction, other.snackAction, t)!,
        );
}
