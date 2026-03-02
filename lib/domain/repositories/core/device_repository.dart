import 'package:fpdart/fpdart.dart';

import '../../../core/error/failures.dart';
import '../../entities/core/device_entity.dart';

/// 设备仓库接口（领域层）
/// 定义了设备相关的所有操作，但不包含具体实现
abstract class DeviceRepository {
  /// 获取所有设备
  Future<Either<Failure, List<DeviceEntity>>> getDevices();
  
  /// 添加设备
  Future<Either<Failure, void>> addDevice(DeviceEntity device);
  
  /// 删除设备
  Future<Either<Failure, void>> removeDevice(String deviceId);
  
  /// 更新设备
  Future<Either<Failure, void>> updateDevice(DeviceEntity device);
  
  /// 获取当前选中的设备
  Future<Either<Failure, DeviceEntity?>> getSelectedDevice();
  
  /// 设置选中的设备
  Future<Either<Failure, void>> setSelectedDevice(DeviceEntity device);
}
