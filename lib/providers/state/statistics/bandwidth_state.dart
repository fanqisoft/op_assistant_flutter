import 'package:fl_chart/fl_chart.dart';

class BandwidthState {
  List<FlSpot> rxSpots;
  List<FlSpot> txSpots;
  double timeCounter;  // 时间轴计数器
  String currentRxRate;  // 当前下载速度 = 实时速率
  String avgRxRate;   // 平均下载速度  = (平均速率)
  String peakRxRate;  // 峰值下载速度  (峰值速率)
  String currentTxRate;  // 当前上传速度
  String avgTxRate;   // 平均上传速度
  String peakTxRate; // 峰值上传速度
  BandwidthState({
    required this.rxSpots,
    required this.txSpots,
    this.timeCounter = 0,
    this.currentRxRate = '-',
    this.avgRxRate = '-',
    this.peakRxRate = '-',
    this.currentTxRate = '-',
    this.avgTxRate = '-',
    this.peakTxRate = '-',
  });

  /// 复制并修改部分属性
  BandwidthState copyWith({
    required List<FlSpot> rxSpots,
    required List<FlSpot> txSpots,
    required double timeCounter,
    required String currentRxRate,
    required String avgRxRate,
    required String peakRxRate,
    required String currentTxRate,
    required String avgTxRate,
    required String peakTxRate,
  }) {
    return BandwidthState(
      rxSpots: rxSpots ?? this.rxSpots,
      txSpots: txSpots ?? this.txSpots,
      timeCounter: timeCounter ?? this.timeCounter,
      currentRxRate: currentRxRate ?? this.currentRxRate,
      avgRxRate: avgRxRate ?? this.avgRxRate,
      peakRxRate: peakRxRate ?? this.peakRxRate,
      currentTxRate: currentTxRate ?? this.currentTxRate,
      avgTxRate: avgTxRate ?? this.avgTxRate,
      peakTxRate: peakTxRate ?? this.peakTxRate,
    );
  }
}