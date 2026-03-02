import 'dart:async';
import 'package:fpdart/fpdart.dart';
import 'package:op_assistant/core/extension/either_extension.dart';
import 'package:op_assistant/domain/entities/core/device_entity.dart';
import 'package:op_assistant/domain/usecases/base/no_params.dart';
import 'package:op_assistant/domain/usecases/device/remove_device_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/usecases/device/add_device_usecase.dart';
import '../../domain/usecases/device/save_selected_device_usecase.dart';
import '../../domain/usecases/openwrt/login_usecase.dart';
import '../global_providers.dart';
import '../state/device_state.dart';

part 'device_notifier.g.dart';

@riverpod
class DeviceNotifier extends _$DeviceNotifier {
  @override
  FutureOr<DeviceState> build() async {
    final getDevicesUseCase = await ref.read(getDevicesUseCaseProvider.future);
    final devices = await getDevicesUseCase.call(NoParams()).unwrap();

    final getSelectedDeviceUsecase = await ref.read(getSelectedDeviceUsecaseProvider.future);
    final selected = await getSelectedDeviceUsecase.call(NoParams()).unwrap();

    return DeviceState(
      devices: devices,
      selectedDevice: selected,
      currentSessionId: selected?.sessionId,
    );
  }

  // --- 业务方法 ---
  Future<void> removeDevice(String id) async {
    final currentState = state.value!;
    List<DeviceEntity> devices = currentState.devices.toList();
    devices.removeWhere((d) => d.id == id);
    final removeDeviceUseCase = await ref.read(removeDeviceUseCaseProvider.future);
    await removeDeviceUseCase.call(RemoveDeviceParams(deviceId: id));
    // 更新状态
    state = AsyncData(currentState.copyWith(devices: devices));
  }

  Future<void> selectDevice(DeviceEntity device) async {
    final currentState = state.value!;
    final saveSelectedDeviceUsecase = await ref.read(saveSelectedDeviceUsecaseProvider.future);
    await saveSelectedDeviceUsecase.call(SaveDeviceParams(device: device));
    state = AsyncData(currentState.copyWith(
      selectedDevice: device,
      currentSessionId: device.sessionId,
      lastError: null,
    ));
  }

  // 登录逻辑重构
  Future<bool> login() async {
    final currentState = state.value!;
    final selectedDevice = currentState.selectedDevice;
    if (selectedDevice == null) return false;

    // 进入加载状态
    state = AsyncData(currentState.copyWith(isLoading: true, lastError: null));

    try {
      final loginUseCase = await ref.read(loginUseCaseProvider.future);
      final callResult = await loginUseCase.call(LoginParams(device: currentState.selectedDevice!));

      switch (callResult) {
        case Right(:final value):
          DateTime timeout = DateTime.now().add(Duration(seconds: value['timeout']));
          DeviceEntity device = selectedDevice.copyWith(sessionId: value['session'], timeout: timeout,apps: value['apps']);
          state = AsyncData(state.value!.copyWith(
            selectedDevice: device,
            currentSessionId: value['session'],
            isLoading: false,
          ));
          final saveSelectedDeviceUsecase = await ref.read(saveSelectedDeviceUsecaseProvider.future);
          await saveSelectedDeviceUsecase.call(SaveDeviceParams(device: device));
        return true;
        case Left(:final value):
          state = AsyncData(state.value!.copyWith(
            lastError: value.message,
            isLoading: false,
          ));
          return false;
      }
    } catch (e) {
      state = AsyncData(state.value!.copyWith(
        lastError: e.toString(),
        isLoading: false,
      ));
      return false;
    }
  }


  Future<void> addDevice(DeviceEntity device) async {
    final currentState = state.value!;
    final newDevices = [...currentState.devices, device];
    final addDeviceUseCase = await ref.read(addDeviceUseCaseProvider.future);
    await addDeviceUseCase.call(AddDeviceParams(device: device));
    // 更新状态
    state = AsyncData(currentState.copyWith(devices: newDevices));
  }
}