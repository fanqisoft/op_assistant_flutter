import 'package:fpdart/fpdart.dart';

import '../../../core/error/failures.dart';
import '../../entities/core/device_entity.dart';
import '../../repositories/core/device_repository.dart';
import '../base/no_params.dart';
import '../base/use_case.dart';

/// 获取选中的设备
class GetSelectedDeviceUsecase implements UseCase<DeviceEntity?, NoParams> {
  final DeviceRepository _repository;

  GetSelectedDeviceUsecase({required DeviceRepository deviceRepository}): _repository = deviceRepository;

  @override
  Future<Either<Failure, DeviceEntity?>> call(NoParams params) async {
    return await _repository.getSelectedDevice();
  }
}
