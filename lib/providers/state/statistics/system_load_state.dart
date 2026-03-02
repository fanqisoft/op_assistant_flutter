import 'package:fl_chart/fl_chart.dart';

class SystemLoadState {
  List<FlSpot> load1mSpots;
  List<FlSpot> load5mSpots;
  List<FlSpot> load15mSpots;
  double timeCounter = 0;  // 时间轴计数器
  double current1m;
  double current5m;
  double current15m;
  double avg1m;
  double avg5m;
  double avg15m;
  double peak1m;
  double peak5m;
  double peak15m;
  SystemLoadState({
    required this.load1mSpots,
    required this.load5mSpots,
    required this.load15mSpots,
    this.timeCounter = 0,
    this.current1m = 0,
    this.current5m = 0,
    this.current15m = 0,
    this.avg1m = 0,
    this.avg5m = 0,
    this.avg15m = 0,
    this.peak1m = 0,
    this.peak5m = 0,
    this.peak15m = 0,
  });

  /// 复制并修改部分属性
  SystemLoadState copyWith({
    required List<FlSpot> load1mSpots,
    required List<FlSpot> load5mSpots,
    required List<FlSpot> load15mSpots,
    required double timeCounter, // 时间轴计数器
    required double current1m,
    required double current5m,
    required double current15m,
    required double avg1m,
    required double avg5m,
    required double avg15m,
    required double peak1m,
    required double peak5m,
    required double peak15m,
  }) {
    return SystemLoadState(
      load1mSpots: load1mSpots ?? this.load1mSpots,
      load5mSpots: load5mSpots ?? this.load5mSpots,
      load15mSpots: load15mSpots ?? this.load15mSpots,
      timeCounter: timeCounter ?? this.timeCounter,
      current1m: current1m ?? this.current1m,
      current5m: current5m ?? this.current5m,
      current15m: current15m ?? this.current15m,
      avg1m: avg1m ?? this.avg1m,
      avg5m: avg5m ?? this.avg5m,
      avg15m: avg15m ?? this.avg15m,
      peak1m: peak1m ?? this.peak1m,
      peak5m: peak5m ?? this.peak5m,
      peak15m: peak15m ?? this.peak15m,
    );
  }
}