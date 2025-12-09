import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fvm_claude_code_demo/features/timer/timer_page.dart';
import 'package:fvm_claude_code_demo/features/timer/timer_state.dart';

void main() {
  group('TimerPage Golden Tests', () {
    testWidgets('initial state', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: TimerPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await expectLater(
        find.byType(TimerPage),
        matchesGoldenFile('goldens/timer_page_initial.png'),
      );
    });

    testWidgets('running state', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            timerProvider.overrideWith(() => _RunningTimerNotifier()),
          ],
          child: const MaterialApp(
            home: TimerPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await expectLater(
        find.byType(TimerPage),
        matchesGoldenFile('goldens/timer_page_running.png'),
      );
    });

    testWidgets('stopped state with elapsed time', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            timerProvider.overrideWith(() => _StoppedTimerNotifier()),
          ],
          child: const MaterialApp(
            home: TimerPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await expectLater(
        find.byType(TimerPage),
        matchesGoldenFile('goldens/timer_page_stopped.png'),
      );
    });

    testWidgets('button interactions', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: TimerPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Initial state: Start enabled, Stop disabled
      final startButton = find.widgetWithText(ElevatedButton, 'Start');
      final stopButton = find.widgetWithText(ElevatedButton, 'Stop');
      final resetButton = find.widgetWithText(ElevatedButton, 'Reset');

      expect(tester.widget<ElevatedButton>(startButton).enabled, isTrue);
      expect(tester.widget<ElevatedButton>(stopButton).enabled, isFalse);
      expect(tester.widget<ElevatedButton>(resetButton).enabled, isFalse);

      // Tap start
      await tester.tap(startButton);
      await tester.pump();

      // Running state: Start disabled, Stop enabled
      expect(tester.widget<ElevatedButton>(startButton).enabled, isFalse);
      expect(tester.widget<ElevatedButton>(stopButton).enabled, isTrue);
      expect(tester.widget<ElevatedButton>(resetButton).enabled, isTrue);

      // Tap stop
      await tester.tap(stopButton);
      await tester.pump();

      // Stopped state: Start enabled, Stop disabled
      expect(tester.widget<ElevatedButton>(startButton).enabled, isTrue);
      expect(tester.widget<ElevatedButton>(stopButton).enabled, isFalse);
      expect(tester.widget<ElevatedButton>(resetButton).enabled, isTrue);

      // Tap reset
      await tester.tap(resetButton);
      await tester.pump();

      // Back to initial state
      expect(tester.widget<ElevatedButton>(startButton).enabled, isTrue);
      expect(tester.widget<ElevatedButton>(stopButton).enabled, isFalse);
      expect(tester.widget<ElevatedButton>(resetButton).enabled, isFalse);
    });
  });
}

class _RunningTimerNotifier extends Timer {
  @override
  TimerData build() {
    return TimerData(
      startTime: DateTime(2024, 1, 1, 10, 0, 0),
      isRunning: true,
    );
  }
}

class _StoppedTimerNotifier extends Timer {
  @override
  TimerData build() {
    return TimerData(
      startTime: DateTime(2024, 1, 1, 10, 0, 0),
      endTime: DateTime(2024, 1, 1, 10, 5, 30),
      isRunning: false,
    );
  }
}
