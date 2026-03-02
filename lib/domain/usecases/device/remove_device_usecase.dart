import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import '../../../core/error/failures.dart';
import '../../repositories/core/device_repository.dart';
import '../base/use_case.dart';

class RemoveDeviceParams extends Equatable {
  final String deviceId;

  const RemoveDeviceParams({required this.deviceId});

  @override
  List<Object?> get props => [deviceId];
}

class RemoveDeviceUseCase implements UseCase<void, RemoveDeviceParams> {
  final DeviceRepository _repository;

  RemoveDeviceUseCase({required DeviceRepository repository}): _repository = repository;

  @override
  Future<Either<Failure, void>> call(RemoveDeviceParams params) async {
    // 这里可以添加业务逻辑验证
    if (params.deviceId == null) {
      return const Left(ValidationFailure('设备Id不能为空'));
    }
    return await _repository.removeDevice(params.deviceId);
  }
}
