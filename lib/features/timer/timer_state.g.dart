// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timer_state.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Timer)
const timerProvider = TimerProvider._();

final class TimerProvider extends $NotifierProvider<Timer, TimerData> {
  const TimerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'timerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$timerHash();

  @$internal
  @override
  Timer create() => Timer();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TimerData value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TimerData>(value),
    );
  }
}

String _$timerHash() => r'a3f459ba69e8af4312fe742573827a193981db16';

abstract class _$Timer extends $Notifier<TimerData> {
  TimerData build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<TimerData, TimerData>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TimerData, TimerData>,
              TimerData,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
