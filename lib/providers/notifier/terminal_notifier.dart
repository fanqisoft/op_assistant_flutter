import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/terminal/terminal_info_entity.dart';
import '../../domain/entities/terminal/wireless_device_entity.dart';
import '../../domain/entities/terminal/dhcp_v4_lease_entity.dart';
import '../../domain/entities/terminal/dhcp_v6_lease_entity.dart';
import '../global_providers.dart';

part 'terminal_notifier.g.dart';

@riverpod
class TerminalNotifier extends _$TerminalNotifier {
  @override
  Future<TerminalInfoEntity> build() async {
    // 默认执行全量加载
    return _fetchAll();
  }

  // 全量刷新：用于“无线终端”标签页
  Future<void> refreshAll() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _fetchAll());
  }

  // 局部刷新：用于“DHCP”标签页
  Future<void> refreshDhcpOnly() async {
    // 保持旧数据，仅显示 loading 状态（可选）
    final service = await ref.read(terminalServiceProvider.future);
    final result = await service.getTerminalNoDeviceInfo();

    result.fold(
          (failure) => state = AsyncError(failure, StackTrace.current),
          (newDhcpInfo) {
        // 关键：保留现有的无线设备，仅更新 DHCP 部分
        final currentState = state.value;
        state = AsyncData(TerminalInfoEntity(
          wirelessDevices: currentState?.wirelessDevices ?? [],
          dhcpV4Leases: newDhcpInfo.dhcpV4Leases,
          dhcpV6Leases: newDhcpInfo.dhcpV6Leases,
        ));
      },
    );
  }

  Future<TerminalInfoEntity> _fetchAll() async {
    final service = await ref.read(terminalServiceProvider.future);
    final result = await service.getTerminalInfo();
    return result.getOrElse((l) => throw l);
  }

  Future<void> kick(WirelessDeviceEntity device) async {
    final service = await ref.read(terminalServiceProvider.future);
    // 踢除后本地状态乐观更新
    final current = state.value;
    if (current != null) {
      state = AsyncData(current.copyWith(
        wirelessDevices: current.wirelessDevices.where((d) => d.mac != device.mac).toList(),
      ));
    }
    await service.kickClient(device);
  }
}

// --- 派生 Provider：实现精准刷新 ---

@riverpod
Future<List<WirelessDeviceEntity>> wirelessDevices(Ref ref) async {
  // 只有当 wirelessDevices 变化时，监听此 provider 的 Widget 才会重绘
  return ref.watch(terminalProvider.select((s) => s.value?.wirelessDevices ?? []));
}

@riverpod
Future<List<DhcpV4LeaseEntity>> dhcpV4Leases(Ref ref) async {
  return ref.watch(terminalProvider.select((s) => s.value?.dhcpV4Leases ?? []));
}

@riverpod
Future<List<DhcpV6LeaseEntity>> dhcpV6Leases(Ref ref) async {
  return ref.watch(terminalProvider.select((s) => s.value?.dhcpV6Leases ?? []));
}