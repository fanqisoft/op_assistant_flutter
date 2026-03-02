import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import '../../../core/error/failures.dart';
import '../../entities/core/device_entity.dart';
import '../../repositories/core/openwrt_repository.dart';
import '../base/use_case.dart';

/// 登录用例参数
class LoginParams extends Equatable {
  final DeviceEntity device;
  
  const LoginParams({required this.device});
  
  @override
  List<Object?> get props => [device];
}

/// 登录用例
class LoginUseCase implements UseCase<Map<String,dynamic>, LoginParams> {
  final OpenWrtRepository _repository;
  
  LoginUseCase({required OpenWrtRepository openWrtRepository}): _repository = openWrtRepository;
  
  @override
  Future<Either<Failure, Map<String,dynamic>>> call(LoginParams params) async {
    // 验证用户名和密码
    if (params.device.username.isEmpty || params.device.password.isEmpty) {
      return const Left(ValidationFailure('用户名或密码不能为空'));
    }
    
    return await _repository.login();
  }
}
