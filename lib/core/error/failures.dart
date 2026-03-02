import 'package:equatable/equatable.dart';

/// 基础失败类
abstract class Failure extends Equatable {
  final String message;
  
  const Failure(this.message);
  
  @override
  List<Object?> get props => [message];
}

/// 服务器失败
class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

/// 网络连接失败
class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

/// 认证失败
class AuthenticationFailure extends Failure {
  const AuthenticationFailure(super.message);
}

/// 缓存失败
class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

/// 验证失败
class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

/// 未知失败
class UnknownFailure extends Failure {
  const UnknownFailure(super.message);
}
