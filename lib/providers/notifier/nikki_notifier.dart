import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:op_assistant/domain/entities/application/plugin/exec_status_entity.dart';
import '../../domain/entities/application/plugin/nikki_subscription_state.dart';
import '../../domain/entities/application/plugin/nikki_version_entity.dart';
import '../global_providers.dart';

final nikkiVersionDataProvider = FutureProvider<NikkiVersionEntity>((ref) async {
  final service = await ref.watch(pluginNikkiServiceProvider.future);
  final result = await service.getVersionData();
  return result.fold(
        (l) => throw Exception(l.message),
        (r) => r,
  );
});


final nikkiExecStatusProvider = AsyncNotifierProvider<NikkiExecStatusNotifier, ExecStatusEntity>(NikkiExecStatusNotifier.new);
class NikkiExecStatusNotifier extends AsyncNotifier<ExecStatusEntity> {
  @override
  FutureOr<ExecStatusEntity> build() async {
    return _fetchAll();
  }

  Future<ExecStatusEntity> _fetchAll() async {
    final service = await ref.read(pluginNikkiServiceProvider.future);
    final result = await service.getExecStatus();
    return result.fold(
            (l) => ExecStatusEntity(enabled: false, running: false, start: 0, stop: 0),
            (r) => r,
    );
  }

  Future<void> refreshAll() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _fetchAll());
  }

  void toggleRunning(bool value) async{
    final service = await ref.read(pluginNikkiServiceProvider.future);
    await service.setProgramStatus(value);
    state = AsyncData(state.value!.copyWith(enabled: value,running: value));
  }
}


final nikkiSubscriptionProvider = AsyncNotifierProvider<NikkiSubscriptionNotifier, NikkiSubscriptionState>(NikkiSubscriptionNotifier.new);
class NikkiSubscriptionNotifier extends AsyncNotifier<NikkiSubscriptionState> {
  @override
  FutureOr<NikkiSubscriptionState> build() async {
    return _fetchAll();
  }

  Future<NikkiSubscriptionState> _fetchAll() async {
    final service = await ref.read(pluginNikkiServiceProvider.future);
    final result = await service.getSubscriptionData();
    final currentState = state.value;

    return result.fold(
          (l) {
            if(currentState == null){
              return NikkiSubscriptionState(
                subscriptions: [],
                selectedSubscriptionName: null,
                currentSubscriptionName: null,
              );
            }else{
              return currentState!.copyWith(
                subscriptions: currentState!.subscriptions,
                selectedSubscriptionName: currentState!.selectedSubscriptionName,
                currentSubscriptionName: currentState!.currentSubscriptionName,
              );
            }
          },
          (r) {
            if(currentState == null){
              return NikkiSubscriptionState(
              subscriptions: r.subscriptions,
              selectedSubscriptionName: r.currentSubscriptionName,
              currentSubscriptionName: r.currentSubscriptionName,
              );
            }else{
              return currentState!.copyWith(
                subscriptions: r.subscriptions,
                selectedSubscriptionName: currentState.selectedSubscriptionName,
                currentSubscriptionName: r.currentSubscriptionName,
              );
            }
          },
    );
  }

  Future<void> refreshAll() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _fetchAll());
  }

  // 应用配置的异步逻辑
  Future<void> applyConfig() async {
    final currentState = state.value;
    if(currentState == null) return;
    final service = await ref.read(pluginNikkiServiceProvider.future);
    await service.setSubscriptionConfig(currentState.selectedSubscriptionName!);
    state = AsyncData(state.value!.copyWith(currentSubscriptionName: state.value!.selectedSubscriptionName));
  }

  void selectConfig(String config) => state = AsyncData(state.value!.copyWith(selectedSubscriptionName:config));
}