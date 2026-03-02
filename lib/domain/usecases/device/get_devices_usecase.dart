import 'package:fpdart/fpdart.dart';

import '../../../core/error/failures.dart';
import '../../entities/core/device_entity.dart';
import '../../repositories/core/device_repository.dart';
import '../base/no_params.dart';
import '../base/use_case.dart';

/// 获取设备列表用例
class GetDevicesUseCase implements UseCase<List<DeviceEntity>, NoParams> {
  final DeviceRepository _repository;
  
  GetDevicesUseCase({required DeviceRepository deviceRepository}):_repository = deviceRepository;
  
  @override
  Future<Either<Failure, List<DeviceEntity>>> call(NoParams params) async {
    return await _repository.getDevices();
  }
}
