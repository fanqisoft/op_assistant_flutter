import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/core/device_model.dart';
import '../../providers/global_providers.dart';

part 'selected_device_notifier.g.dart';

@riverpod
class SelectedDeviceNotifier extends _$SelectedDeviceNotifier{
  @override
  DeviceModel? build() {
    // 初始化时从 Service 加载一次
    return ref.read(deviceServiceProvider).requireValue.getSelectedDevice();
  }

  Future<void> selectDevice(DeviceModel device) async {
    // 1. 调用 Service 进行持久化
    await ref.read(deviceServiceProvider).requireValue.saveSelectedDevice(device);
    // 2. 更新状态 (这会自动通知所有监听的 UI)
    state = device;
  }

  Future<void> clear() async {
    await ref.read(deviceServiceProvider).requireValue.clearSelectedDevice();
    state = null;
  }

  // 供 UseCase 调用来更新 UI 状态
  void updateState(DeviceModel? device) {
    state = device;
  }
}