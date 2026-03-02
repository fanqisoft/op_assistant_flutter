import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:op_assistant/core/services/selected_device_notifier.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/error/failures.dart';
import '../../../domain/entities/core/device_entity.dart';
import '../../../domain/entities/core/device_model.dart';
import '../../../domain/repositories/core/device_repository.dart';
import '../../../core/services/device_service.dart';

/// 设备仓库实现
class DeviceRepositoryImpl implements DeviceRepository {
  final DeviceService _deviceService;
  final Ref _ref;
  
  DeviceRepositoryImpl({required DeviceService deviceService,required Ref ref}):_deviceService = deviceService,_ref = ref;
  
  @override
  Future<Either<Failure, List<DeviceEntity>>> getDevices() async {
    try {
      final devices = await _deviceService.getDevices();
      return Right(devices.map((model) => model.toEntity()).toList());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, void>> addDevice(DeviceEntity device) async {
    try {
      final devices = await _deviceService.getDevices();
      
      // 检查是否已存在相同 ID 的设备
      if (devices.any((d) => d.id == device.id)) {
        return const Left(ValidationFailure('设备已存在'));
      }
      
      devices.add(DeviceModel.fromEntity(device));
      await _deviceService.saveDevices(devices);
      // 更新全局应用状态 (Notifier)
      _ref.read(selectedDeviceProvider.notifier).updateState(device as DeviceModel?);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, void>> removeDevice(String deviceId) async {
    try {
      final devices = await _deviceService.getDevices();
      devices.removeWhere((device) => device.id == deviceId);
      await _deviceService.saveDevices(devices);
      
      // 如果删除的是当前选中的设备，清除选中状态
      final selectedDevice = await _deviceService.getSelectedDevice();
      if (selectedDevice?.id == deviceId) {
        await _deviceService.clearSelectedDevice();
      }
      
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, void>> updateDevice(DeviceEntity device) async {
    try {
      final devices = await _deviceService.getDevices();
      final index = devices.indexWhere((d) => d.id == device.id);
      
      if (index == -1) {
        return const Left(ValidationFailure('设备不存在'));
      }
      
      devices[index] = DeviceModel.fromEntity(device);
      await _deviceService.saveDevices(devices);
      
      // 如果更新的是当前选中的设备，同时更新选中状态
      final selectedDevice = await _deviceService.getSelectedDevice();
      if (selectedDevice?.id == device.id) {
        await _deviceService.saveSelectedDevice(DeviceModel.fromEntity(device));
      }
      
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, DeviceEntity?>> getSelectedDevice() async {
    try {
      final device = await _deviceService.getSelectedDevice();
      return Right(device?.toEntity());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, void>> setSelectedDevice(DeviceEntity device) async {
    try {
      await _deviceService.saveSelectedDevice(DeviceModel.fromEntity(device));
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
