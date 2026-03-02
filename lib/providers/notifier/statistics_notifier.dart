import 'dart:async';
import 'dart:math';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:op_assistant/providers/global_providers.dart';
import 'package:op_assistant/providers/state/statistics/system_load_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/entities/statistics/network_interface_entity.dart';
import '../../utils/tools.dart';
import '../state/statistics/bandwidth_state.dart';

final appLifecycleStateProvider = StateProvider<AppLifecycleState>((ref) => AppLifecycleState.resumed);


// 获取网卡列表 (只在初始化时运行一次)
final networkInterfacesProvider = FutureProvider<List<NetworkInterfaceEntity>>((ref) async {
  final service = await ref.watch(statisticsServiceProvider.future); // 假设你有一个 serviceProvider
  final result = await service.getNetworkInterfaces();
  return result.fold(
        (l) => throw Exception(l.message),
        (r) => r,
  );
});


// @riverpod
// Future<List<NetworkInterfaceEntity>> networkInterfaces(Ref ref) async {
//   final service = ref.watch(statisticsServiceProvider);
//   final result = await service.getNetworkInterfaces();
//
//   return result.fold(
//         (failure) => throw Exception(failure.message),
//         (list) => list,
//   );
// }


// 当前选中的网卡名称
final selectedInterfaceProvider = StateProvider<String>((ref) => 'br-lan');

// @riverpod
// class SelectedInterface extends _$SelectedInterface {
//   @override
//   String build() => 'br-lan';
//
//   void update(String name) => state = name;
// }


// 1. 带宽 Notifier
final bandwidthNotifierProvider = AsyncNotifierProvider<BandwidthNotifier, BandwidthState>(BandwidthNotifier.new);
class BandwidthNotifier extends AsyncNotifier<BandwidthState> {
  Timer? _timer;

  @override
  FutureOr<BandwidthState> build() async{
    ref.listen(selectedInterfaceProvider, (previous, next) {
      if (previous != next) {
        _handleInterfaceChange();
      }
    });

    ref.listen(appLifecycleStateProvider, (previous, next) {
      if (next == AppLifecycleState.resumed && previous != AppLifecycleState.resumed) {
        _fetch();
      }
    });

    ref.onDispose(() {
      _timer?.cancel();
    });

    Future.microtask(() => _fetch());

    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      final lifecycleState = ref.read(appLifecycleStateProvider);
      if (lifecycleState == AppLifecycleState.resumed) {
        _fetch();
      }
    });

    return await _initialFetch();
  }

  // 专门用于初始化的抓取，返回对象而不是 void
  Future<BandwidthState> _initialFetch() async {
    final service = await ref.read(statisticsServiceProvider.future);
    final iface = ref.read(selectedInterfaceProvider);
    final result = await service.getBandwidthInfo("interface", iface);

    return result.fold(
          (l) => BandwidthState(rxSpots: [], txSpots: []), // 失败时返回空状态或抛出异常
          (r) => BandwidthState(
        rxSpots: [FlSpot(0, r.currentRxRate)],
        txSpots: [FlSpot(0, r.currentTxRate)],
        timeCounter: 0,
        currentRxRate: Tools.formatBandwidth(r.currentRxRate),
        currentTxRate: Tools.formatBandwidth(r.currentTxRate),
        avgRxRate: Tools.formatBandwidth(r.currentRxRate),
        peakRxRate: Tools.formatBandwidth(r.currentRxRate),
        avgTxRate: Tools.formatBandwidth(r.currentTxRate),
        peakTxRate: Tools.formatBandwidth(r.currentTxRate),
      ),
    );
  }

  // 3. 当网卡改变时执行的操作
  void _handleInterfaceChange() {
    // 立即重置本地状态数据，让图表清空
    final newState = BandwidthState(rxSpots: [], txSpots: []);
    state = AsyncData(newState);

    // 立即执行一次抓取，不需要等待下一个 3 秒周期
    _fetch();
  }

  Future<void> _fetch() async {
    final service = await ref.read(statisticsServiceProvider.future);
    final iface = ref.read(selectedInterfaceProvider);
    final bandwidthEntity = await service.getBandwidthInfo("interface", iface);
    final currentState = state.value;
    if (currentState == null) return;
    // ... 仅处理网络逻辑并更新 state
    bandwidthEntity.fold((l) => null, (r) {
      final nextTimeCounter = currentState.timeCounter + 1;
      // 创建新的列表，而不是修改旧列表
      final newRxSpots = [...currentState.rxSpots, FlSpot(nextTimeCounter.toDouble(), r.currentRxRate)];
      final newTxSpots = [...currentState.txSpots, FlSpot(nextTimeCounter.toDouble(), r.currentTxRate)];
      // 窗口滚动处理
      if (newRxSpots.length > AppConstants.defaultChartWindowSize) {
        newRxSpots.removeAt(0);
        newTxSpots.removeAt(0);
      }

      // 使用 copyWith 或重新构造 state（取决于你的 BandwidthState 定义）
      state = AsyncData(currentState.copyWith(
        rxSpots: newRxSpots,
        txSpots: newTxSpots,
        timeCounter: nextTimeCounter,
        currentRxRate: Tools.formatBandwidth(r.currentRxRate),
        currentTxRate: Tools.formatBandwidth(r.currentTxRate),
        avgRxRate: Tools.formatBandwidth(newRxSpots.map((s) => s.y).reduce((a, b) => a + b) /
            newRxSpots.length),
        peakRxRate: Tools.formatBandwidth(newRxSpots.map((s) => s.y).reduce((a, b) => a > b ? a : b)),
        avgTxRate: Tools.formatBandwidth(newTxSpots.map((s) => s.y).reduce((a, b) => a + b) /
            newTxSpots.length),
        peakTxRate: Tools.formatBandwidth(newTxSpots.map((s) => s.y).reduce((a, b) => a > b ? a : b)),
      ));
    });
  }
}

// 2. 负载 Notifier
final loadNotifierProvider = AsyncNotifierProvider<LoadNotifier, SystemLoadState>(LoadNotifier.new);
class LoadNotifier extends AsyncNotifier<SystemLoadState> {
  Timer? _timer;
  @override
  FutureOr<SystemLoadState> build() async {
    ref.listen(appLifecycleStateProvider, (previous, next) {
      if (next == AppLifecycleState.resumed && previous != AppLifecycleState.resumed) {
        _fetch();
      }
    });

    ref.onDispose(() => _timer?.cancel());
    Future.microtask(() => _fetch());
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      final lifecycleState = ref.read(appLifecycleStateProvider);
      if (lifecycleState == AppLifecycleState.resumed) {
        _fetch();
      }
    });
    return await _initialFetch();
  }

  // 专门用于初始化的抓取，返回对象而不是 void
  Future<SystemLoadState> _initialFetch() async {
    final service = await ref.read(statisticsServiceProvider.future);
    final result = await service.getSystemLoadInfo("load");

    return result.fold(
          (l) => SystemLoadState(load1mSpots: [], load5mSpots: [], load15mSpots: []), // 失败时返回空状态或抛出异常
          (r) => SystemLoadState(
            load1mSpots: [FlSpot(0, r.current1m)],
            load5mSpots: [FlSpot(0, r.current5m)],
            load15mSpots:[FlSpot(0, r.current15m)],
            timeCounter: 0,
            current1m: r.current1m,
            current5m: r.current5m,
            current15m: r.current15m,
            avg1m: r.current1m,
            avg5m: r.current5m,
            avg15m: r.current15m,
            peak1m: r.current1m,
            peak5m: r.current5m,
            peak15m: r.current15m,
      ),
    );
  }

  Future<void> _fetch() async {
    final service = await ref.read(statisticsServiceProvider.future);
    final result = await service.getSystemLoadInfo("load");
    final currentState = state.value;
    if (currentState == null) return;
  result.fold((l) => null, (r) {
    final nextTimeCounter = currentState.timeCounter + 1;
       // 创建新的列表，而不是修改旧列表
      final newLoad1mSpots = [...currentState.load1mSpots, FlSpot(nextTimeCounter.toDouble(), r.current1m)];
      final newLoad5mSpots = [...currentState.load5mSpots, FlSpot(nextTimeCounter.toDouble(), r.current5m)];
      final newLoad15mSpots = [...currentState.load15mSpots, FlSpot(nextTimeCounter.toDouble(), r.current15m)];

      // 如果数据点超过窗口大小，移除最旧的一个，实现“滚动”效果
      if (newLoad1mSpots.length > AppConstants.defaultChartWindowSize){
        newLoad1mSpots.removeAt(0);
        newLoad5mSpots.removeAt(0);
        newLoad15mSpots.removeAt(0);
      }
      state = AsyncData(currentState.copyWith(
          load1mSpots: newLoad1mSpots,
          load5mSpots: newLoad5mSpots,
          load15mSpots: newLoad15mSpots,
          timeCounter: nextTimeCounter,
          current1m: r.current1m,
          current5m: r.current5m,
          current15m: r.current15m,
          avg1m: newLoad1mSpots.fold(0.0, (sum, item) => sum + item.y) / newLoad1mSpots.length,
          avg5m: newLoad5mSpots.fold(0.0, (sum, item) => sum + item.y) / newLoad5mSpots.length,
          avg15m: newLoad15mSpots.fold(0.0, (sum, item) => sum + item.y) / newLoad15mSpots.length,
          peak1m: newLoad1mSpots.map((e) => e.y).fold(0.0, max),
          peak5m: newLoad5mSpots.map((e) => e.y).fold(0.0, max),
          peak15m: newLoad15mSpots.map((e) => e.y).fold(0.0, max),
      ));
    });
  }
}
