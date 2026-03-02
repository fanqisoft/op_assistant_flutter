import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:op_assistant/domain/entities/core/device_entity.dart';

part 'device_state.freezed.dart';
//part 'device_state.g.dart';

@freezed
abstract class DeviceState with _$DeviceState {
  const factory DeviceState({
    @Default([]) List<DeviceEntity> devices,
    DeviceEntity? selectedDevice,
    String? currentSessionId,
    @Default(false) bool isLoading,
    String? lastError,
  }) = _DeviceState;

  //factory DeviceState.fromJson(Map<String, dynamic> json) => _$DeviceStateFromJson(json);
}