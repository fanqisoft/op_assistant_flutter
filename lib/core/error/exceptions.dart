/// 基础异常类
class AppException implements Exception {
  final String message;
  final int? code;
  
  AppException(this.message, [this.code]);
  
  @override
  String toString() => 'AppException: $message${code != null ? ' (code: $code)' : ''}';
}

/// 服务器异常
class ServerException extends AppException {
  ServerException(super.message, [super.code]);
}

/// 网络异常
class NetworkException extends AppException {
  NetworkException(super.message, [super.code]);
}

/// 认证异常
class AuthenticationException extends AppException {
  AuthenticationException(super.message, [super.code]);
}

/// 缓存异常
class CacheException extends AppException {
  CacheException(super.message, [super.code]);
}

/// UBus 访问拒绝异常
class UbusAccessDeniedException extends AuthenticationException {
  UbusAccessDeniedException(String message) : super(message, 32002);
}
