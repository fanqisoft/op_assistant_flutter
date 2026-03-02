import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:op_assistant/domain/entities/network/network_info_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/network/device_group_entity.dart';
import '../../domain/entities/network/network_interface_entity.dart';
import '../../domain/entities/network/wireless_radio_entity.dart';
import '../global_providers.dart';

part 'network_notifier.g.dart';

@riverpod
class NetworkNotifier extends _$NetworkNotifier {
  @override
  Future<NetworkInfoEntity> build() async {
    // 默认执行全量加载
    return _fetchAll();
  }

  Future<void> refreshAll() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _fetchAll());
  }

  Future<void> refreshWirelessDevicesOnly() async {
    // 保持旧数据，仅显示 loading 状态（可选）
    final service = await ref.read(networkServiceProvider.future);
    final result = await service.getWirelessDevicesInfo();

    result.fold(
          (failure) => state = AsyncError(failure, StackTrace.current),
          (newWirelessDevicesInfo) {
        final currentState = state.value;
        state = AsyncData(NetworkInfoEntity(
          networkList: currentState?.networkList ?? [],
          deviceGroupList: currentState?.deviceGroupList ?? [],
          wirelessDevices: newWirelessDevicesInfo,
        ));
      },
    );
  }

  Future<NetworkInfoEntity> _fetchAll() async {
    final service = await ref.read(networkServiceProvider.future);
    final result = await service.getNetworkInfo();
    return result.getOrElse((l) => throw l);
  }

}

// --- 派生 Provider：实现精准刷新 ---

@riverpod
Future<List<NetworkInterfaceEntity>> networkList(Ref ref) async {
  return ref.watch(networkProvider.select((s) => s.value?.networkList ?? []));
}

@riverpod
Future<List<DeviceGroupEntity>> deviceGroupList(Ref ref) async {
  return ref.watch(networkProvider.select((s) => s.value?.deviceGroupList ?? []));
}

@riverpod
Future<List<WirelessRadioEntity>> wirelessDevices(Ref ref) async {
  return ref.watch(networkProvider.select((s) => s.value?.wirelessDevices ?? []));
}