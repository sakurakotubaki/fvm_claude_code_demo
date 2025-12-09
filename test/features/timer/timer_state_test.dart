import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fvm_claude_code_demo/features/timer/timer_state.dart';

void main() {
  group('TimerData', () {
    test('initial state has no start/end time and is not running', () {
      const timerData = TimerData();

      expect(timerData.startTime, isNull);
      expect(timerData.endTime, isNull);
      expect(timerData.isRunning, isFalse);
      expect(timerData.elapsed, isNull);
    });

    test('elapsed returns null when startTime is null', () {
      const timerData = TimerData();

      expect(timerData.elapsed, isNull);
    });

    test('elapsed calculates duration between start and end time', () {
      final startTime = DateTime(2024, 1, 1, 10, 0, 0);
      final endTime = DateTime(2024, 1, 1, 10, 5, 30);
      final timerData = TimerData(
        startTime: startTime,
        endTime: endTime,
        isRunning: false,
      );

      expect(timerData.elapsed, const Duration(minutes: 5, seconds: 30));
    });

    test('copyWith creates new instance with updated values', () {
      final original = TimerData(
        startTime: DateTime(2024, 1, 1, 10, 0, 0),
        isRunning: true,
      );
      final endTime = DateTime(2024, 1, 1, 10, 5, 0);
      final updated = original.copyWith(
        endTime: endTime,
        isRunning: false,
      );

      expect(updated.startTime, original.startTime);
      expect(updated.endTime, endTime);
      expect(updated.isRunning, isFalse);
    });

    test('copyWith can clear startTime and endTime', () {
      final original = TimerData(
        startTime: DateTime(2024, 1, 1, 10, 0, 0),
        endTime: DateTime(2024, 1, 1, 10, 5, 0),
        isRunning: false,
      );
      final cleared = original.copyWith(
        clearStartTime: true,
        clearEndTime: true,
      );

      expect(cleared.startTime, isNull);
      expect(cleared.endTime, isNull);
    });
  });

  group('TimerProvider', () {
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer();
    });

    tearDown(() {
      container.dispose();
    });

    test('initial state is empty TimerData', () {
      final timerData = container.read(timerProvider);

      expect(timerData.startTime, isNull);
      expect(timerData.endTime, isNull);
      expect(timerData.isRunning, isFalse);
    });

    test('start sets startTime and isRunning to true', () {
      container.read(timerProvider.notifier).start();
      final timerData = container.read(timerProvider);

      expect(timerData.startTime, isNotNull);
      expect(timerData.endTime, isNull);
      expect(timerData.isRunning, isTrue);
    });

    test('stop sets endTime and isRunning to false', () {
      container.read(timerProvider.notifier).start();
      container.read(timerProvider.notifier).stop();
      final timerData = container.read(timerProvider);

      expect(timerData.startTime, isNotNull);
      expect(timerData.endTime, isNotNull);
      expect(timerData.isRunning, isFalse);
    });

    test('stop does nothing when timer is not running', () {
      container.read(timerProvider.notifier).stop();
      final timerData = container.read(timerProvider);

      expect(timerData.startTime, isNull);
      expect(timerData.endTime, isNull);
      expect(timerData.isRunning, isFalse);
    });

    test('elapsed time is calculated correctly after stop', () {
      container.read(timerProvider.notifier).start();
      final startTime = container.read(timerProvider).startTime;

      // Simulate some time passing
      container.read(timerProvider.notifier).stop();
      final timerData = container.read(timerProvider);

      expect(timerData.elapsed, isNotNull);
      expect(timerData.elapsed!.inMicroseconds, greaterThanOrEqualTo(0));
      expect(timerData.endTime!.isAfter(startTime!) ||
             timerData.endTime!.isAtSameMomentAs(startTime), isTrue);
    });

    test('reset clears all state', () {
      container.read(timerProvider.notifier).start();
      container.read(timerProvider.notifier).stop();
      container.read(timerProvider.notifier).reset();
      final timerData = container.read(timerProvider);

      expect(timerData.startTime, isNull);
      expect(timerData.endTime, isNull);
      expect(timerData.isRunning, isFalse);
    });

    test('full workflow: start -> stop -> elapsed', () {
      // 1. Start timer
      container.read(timerProvider.notifier).start();
      var timerData = container.read(timerProvider);
      expect(timerData.isRunning, isTrue);
      expect(timerData.startTime, isNotNull);
      final startTime = timerData.startTime!;

      // 2. Stop timer
      container.read(timerProvider.notifier).stop();
      timerData = container.read(timerProvider);
      expect(timerData.isRunning, isFalse);
      expect(timerData.endTime, isNotNull);
      final endTime = timerData.endTime!;

      // 3. Calculate elapsed time
      final elapsed = timerData.elapsed!;
      expect(elapsed, endTime.difference(startTime));
    });
  });
}
