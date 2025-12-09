import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'timer_state.g.dart';

class TimerData {
  const TimerData({
    this.startTime,
    this.endTime,
    this.isRunning = false,
  });

  final DateTime? startTime;
  final DateTime? endTime;
  final bool isRunning;

  Duration? get elapsed {
    if (startTime == null) return null;
    final end = endTime ?? DateTime.now();
    return end.difference(startTime!);
  }

  TimerData copyWith({
    DateTime? startTime,
    DateTime? endTime,
    bool? isRunning,
    bool clearStartTime = false,
    bool clearEndTime = false,
  }) {
    return TimerData(
      startTime: clearStartTime ? null : (startTime ?? this.startTime),
      endTime: clearEndTime ? null : (endTime ?? this.endTime),
      isRunning: isRunning ?? this.isRunning,
    );
  }
}

@riverpod
class Timer extends _$Timer {
  @override
  TimerData build() {
    return const TimerData();
  }

  void start() {
    state = TimerData(
      startTime: DateTime.now(),
      isRunning: true,
    );
  }

  void stop() {
    if (!state.isRunning) return;
    state = state.copyWith(
      endTime: DateTime.now(),
      isRunning: false,
    );
  }

  void reset() {
    state = const TimerData();
  }
}
