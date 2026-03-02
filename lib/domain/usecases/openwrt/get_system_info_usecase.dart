
import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import '../../../core/error/failures.dart';

import '../../entities/core/device_entity.dart';
import '../../entities/core/system_info_entity.dart';
import '../../repositories/core/openwrt_repository.dart';
import '../base/use_case.dart';

/// 获取系统信息参数
class GetSystemInfoParams extends Equatable {
  final DeviceEntity device;
  
  const GetSystemInfoParams({required this.device});
  
  @override
  List<Object?> get props => [device];
}

/// 获取系统信息用例
class GetSystemInfoUseCase implements UseCase<SystemInfoEntity, GetSystemInfoParams> {
  final OpenWrtRepository _repository;
  
  GetSystemInfoUseCase({required OpenWrtRepository openWrtRepository}):_repository = openWrtRepository;
  
  @override
  Future<Either<Failure, SystemInfoEntity>> call(GetSystemInfoParams params) async {
    // 验证设备是否已登录
    if (params.device.sessionId == null || params.device.sessionId!.isEmpty) {
      return const Left(AuthenticationFailure('设备未登录'));
    }
    
    return await _repository.getSystemInfo();
  }
}
