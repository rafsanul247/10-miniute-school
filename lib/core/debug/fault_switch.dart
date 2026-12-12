import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'fault_switch.freezed.dart';
part 'fault_switch.g.dart';

/// Hide the debug switches with `--dart-define=DEBUG_TOOLS=false`.
const debugToolsEnabled = bool.fromEnvironment(
  'DEBUG_TOOLS',
  defaultValue: true,
);

@freezed
abstract class Faults with _$Faults {
  const factory Faults({
    @Default(false) bool failNextLoad,
    @Default(false) bool failNextSave,
  }) = _Faults;
}

/// Makes the next load or save fail exactly once.
///
/// The settings sheet arms it, the mock API takes it. Taking a fault disarms
/// it, so a retry always succeeds.
@Riverpod(keepAlive: true)
class FaultSwitch extends _$FaultSwitch {
  @override
  Faults build() => const Faults();

  void armLoad(bool armed) => state = state.copyWith(failNextLoad: armed);

  void armSave(bool armed) => state = state.copyWith(failNextSave: armed);

  bool takeLoad() {
    final armed = state.failNextLoad;
    if (armed) armLoad(false);
    return armed;
  }

  bool takeSave() {
    final armed = state.failNextSave;
    if (armed) armSave(false);
    return armed;
  }
}
