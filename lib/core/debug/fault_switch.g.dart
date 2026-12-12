// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fault_switch.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Makes the next load or save fail exactly once.
///
/// The settings sheet arms it, the mock API takes it. Taking a fault disarms
/// it, so a retry always succeeds.

@ProviderFor(FaultSwitch)
final faultSwitchProvider = FaultSwitchProvider._();

/// Makes the next load or save fail exactly once.
///
/// The settings sheet arms it, the mock API takes it. Taking a fault disarms
/// it, so a retry always succeeds.
final class FaultSwitchProvider extends $NotifierProvider<FaultSwitch, Faults> {
  /// Makes the next load or save fail exactly once.
  ///
  /// The settings sheet arms it, the mock API takes it. Taking a fault disarms
  /// it, so a retry always succeeds.
  FaultSwitchProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'faultSwitchProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$faultSwitchHash();

  @$internal
  @override
  FaultSwitch create() => FaultSwitch();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Faults value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Faults>(value),
    );
  }
}

String _$faultSwitchHash() => r'16cc95d0cb36bfb28acbf225d6312cdb8533fa61';

/// Makes the next load or save fail exactly once.
///
/// The settings sheet arms it, the mock API takes it. Taking a fault disarms
/// it, so a retry always succeeds.

abstract class _$FaultSwitch extends $Notifier<Faults> {
  Faults build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Faults, Faults>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Faults, Faults>,
              Faults,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
