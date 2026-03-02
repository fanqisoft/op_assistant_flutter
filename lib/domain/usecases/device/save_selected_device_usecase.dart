import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import '../../../core/error/failures.dart';
import '../../entities/core/device_entity.dart';
import '../../repositories/core/device_repository.dart';
import '../base/use_case.dart';

/// 添加设备用例参数
class SaveDeviceParams extends Equatable {
  final DeviceEntity device;

  const SaveDeviceParams({required this.device});

  @override
  List<Object?> get props => [device];
}

/// 保存选中设备用例
class SaveSelectedDeviceUsecase implements UseCase<void, SaveDeviceParams> {
  final DeviceRepository _repository;

  SaveSelectedDeviceUsecase({required DeviceRepository repository}): _repository = repository;

  @override
  Future<Either<Failure, void>> call(SaveDeviceParams params) async {
    // 这里可以添加业务逻辑验证
    if (params.device.name.isEmpty) {
      return const Left(ValidationFailure('设备名称不能为空'));
    }

    if (params.device.host.isEmpty) {
      return const Left(ValidationFailure('设备地址不能为空'));
    }

    return await _repository.setSelectedDevice(params.device);
  }
}
