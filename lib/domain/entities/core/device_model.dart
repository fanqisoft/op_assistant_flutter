import 'device_entity.dart';

/// 设备模型（数据层）
/// 负责数据的序列化和反序列化
class DeviceModel extends DeviceEntity {
  const DeviceModel({
    required super.id,
    required super.name,
    required super.host,
    required super.port,
    required super.username,
    required super.password,
    super.sessionId,
    required super.timeout,
    super.useHttps,
    super.apps,
  });

  /// 从 JSON 创建
  factory DeviceModel.fromJson(Map<String, dynamic> json) {
    var a = "123";
    return DeviceModel(
      id: json['id'] as String,
      name: json['name'] as String,
      host: json['host'] as String,
      port: json['port'] as int,
      username: json['username'] as String,
      password: json['password'] as String,
      sessionId: json['sessionId'] as String?,
      timeout: json['timeout'] == null ? null : DateTime.parse(json['timeout'] as String),
      useHttps: json['useHttps'] as bool? ?? true,
      apps: List<String>.from(json['apps']),
    );
  }

  /// 转换为 JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'host': host,
      'port': port,
      'username': username,
      'password': password,
      'sessionId': sessionId,
      'timeout': timeout?.toIso8601String(),
      'useHttps': useHttps,
      "apps":apps,
    };
  }
  
  /// 从实体创建
  factory DeviceModel.fromEntity(DeviceEntity entity) {
    return DeviceModel(
      id: entity.id,
      name: entity.name,
      host: entity.host,
      port: entity.port,
      username: entity.username,
      password: entity.password,
      sessionId: entity.sessionId,
      timeout: entity.timeout,
      useHttps: entity.useHttps,
      apps: entity.apps,
    );
  }
  
  /// 转换为实体
  DeviceEntity toEntity() {
    return DeviceEntity(
      id: id,
      name: name,
      host: host,
      port: port,
      username: username,
      password: password,
      sessionId: sessionId,
      timeout: timeout,
      useHttps: useHttps,
    );
  }
}
