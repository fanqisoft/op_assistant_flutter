import 'package:equatable/equatable.dart';

/// 设备实体（领域层）
/// 这是纯粹的业务对象，不依赖任何框架
class DeviceEntity extends Equatable {
  final String id;
  final String name;
  final String host;
  final int port;
  final String username;
  final String password;
  final String? sessionId;
  final DateTime? timeout;  // session 超时时间
  final bool useHttps;
  final List<String> apps;
  
  const DeviceEntity({
    required this.id,
    required this.name,
    required this.host,
    required this.port,
    required this.username,
    required this.password,
    this.sessionId,
    this.timeout,
    this.useHttps = true,
    this.apps = const [],
  });
  
  /// 复制并修改部分属性
  DeviceEntity copyWith({
    String? id,
    String? name,
    String? host,
    int? port,
    String? username,
    String? password,
    String? sessionId,
    DateTime? timeout,
    bool? useHttps,
    List<String>? apps,
  }) {
    return DeviceEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      host: host ?? this.host,
      port: port ?? this.port,
      username: username ?? this.username,
      password: password ?? this.password,
      sessionId: sessionId ?? this.sessionId,
      timeout: timeout ?? this.timeout,
      useHttps: useHttps ?? this.useHttps,
      apps: apps ?? this.apps,
    );
  }
  
  @override
  List<Object?> get props => [
    id,
    name,
    host,
    port,
    username,
    password,
    sessionId,
    useHttps,
    apps,
  ];
}
