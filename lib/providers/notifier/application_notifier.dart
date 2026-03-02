import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:op_assistant/domain/entities/application/route_table_state.dart';
import 'package:op_assistant/domain/entities/application/startup_table_state.dart';
import 'package:op_assistant/providers/global_providers.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/entities/application/application_item_entity.dart';
import '../../domain/entities/application/process_table_state.dart';

// 模拟插件 Provider
final pluginProvider = FutureProvider<List<ApplicationItemEntity>>((ref) async{
  final service = await ref.read(applicationServiceProvider.future);
  final result = service.getCurrentSessionPlugins();
  return result.fold(
        (l) => throw Exception(l.message),
        (r){
          List<ApplicationItemEntity> list = [];
          for (var app in r) {
            if(AppConstants.supportedPlugins.containsKey(app)){
              list.add(AppConstants.supportedPlugins[app]!);
            }
          }
          return list;
        },
  );
});


final routeTableNotifierProvider = AsyncNotifierProvider<RouteTableNotifier, RouteTableState>(RouteTableNotifier.new);
class RouteTableNotifier extends AsyncNotifier<RouteTableState> {
  @override
  FutureOr<RouteTableState> build() async {
    return _fetchAll();
  }

  Future<RouteTableState> _fetchAll() async {
    final service = await ref.read(applicationServiceProvider.future);
    final result = await service.getRouteTableData();
    return result.fold(
            (l) => RouteTableState(datas: []),
            (r) => RouteTableState(datas: r)
    );
  }

  Future<void> refreshAll() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _fetchAll());
  }
}


final processNotifierProvider = AsyncNotifierProvider<ProcessNotifier, ProcessTableState>(ProcessNotifier.new);
class ProcessNotifier extends AsyncNotifier<ProcessTableState> {
  Timer? _timer;
  @override
  FutureOr<ProcessTableState> build() async {
    ref.onDispose(() => _timer?.cancel());
    Future.microtask(() => _fetch());
    _timer = Timer.periodic(const Duration(seconds: 3), (_) => _fetch());
    return await _initialFetch();
  }

  // 专门用于初始化的抓取，返回对象而不是 void
  Future<ProcessTableState> _initialFetch() async {
    final service = await ref.read(applicationServiceProvider.future);
    final result = await service.getProcessTableData();

    return result.fold(
          (l) => ProcessTableState(datas: [],expandedPids: {}), // 失败时返回空状态或抛出异常
          (r) => ProcessTableState(datas: r, expandedPids: {}),
    );
  }

  Future<void> _fetch() async {
    final service = await ref.read(applicationServiceProvider.future);
    final result = await service.getProcessTableData();
    final currentState = state.value;
    if (currentState == null) return;
    result.fold((l) => null, (r) {
      state = AsyncData(currentState.copyWith(datas: r, expandedPids: currentState.expandedPids));
    });
  }

  Future<void> toggleProcessDetail(int pid,bool isExpanded) async {
    // 1. 使用 guard 语句确保数据存在
    if (!state.hasValue || state.value?.datas == null) return;

    final oldState = state.value!;

    Map<int,bool> expandedPids = Map.from(oldState.expandedPids);

    if(isExpanded){
      expandedPids[pid] = isExpanded;
    }else{
      expandedPids.remove(pid);
    }

    // 3. 产生一个新的 state 实例
    // copyWith 是状态类（如 RouteTableState）常用的方法
    state = AsyncData(oldState.copyWith(datas: oldState.datas, expandedPids: expandedPids));
  }

}


final startupTableNotifierProvider = AsyncNotifierProvider<StartupTableNotifier, StartupTableState>(StartupTableNotifier.new);
class StartupTableNotifier extends AsyncNotifier<StartupTableState> {
  @override
  FutureOr<StartupTableState> build() async {
    return _fetchAll();
  }

  Future<StartupTableState> _fetchAll() async {
    final service = await ref.read(applicationServiceProvider.future);
    final result = await service.getStartupListData();
    return result.fold(
            (l) => StartupTableState(datas: []),
            (r) => StartupTableState(datas: r)
    );
  }

  Future<void> refreshAll() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _fetchAll());
  }
}



// 用于管理重启状态的 Provider
final rebootNotifierProvider = AsyncNotifierProvider<RebootNotifier, void>(() {
  return RebootNotifier();
});

class RebootNotifier extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {
    // 初始状态通常不需要做特别的操作
  }

  Future<void> rebootDevice() async {
    // 设置状态为加载中
    state = const AsyncLoading();

    // 模拟API调用
    state = await AsyncValue.guard(() async {
      final service = await ref.read(applicationServiceProvider.future);
      await service.rebootDevice();
    });
  }
}


// 定义用于恢复出厂设置的 Provider
final factoryResetNotifierProvider = AsyncNotifierProvider<FactoryResetNotifier, void>(() {
  return FactoryResetNotifier();
});

class FactoryResetNotifier extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {
    // 初始状态为数据（void）
  }

  Future<void> performReset() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final service = await ref.read(applicationServiceProvider.future);
      // await service.resetDevice();
      await Future.delayed(const Duration(seconds: 2));
    });
  }
}


