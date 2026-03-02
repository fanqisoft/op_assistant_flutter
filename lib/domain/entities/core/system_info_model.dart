import 'package:op_assistant/domain/entities/core/system_info_entity.dart';

/// 系统信息模型
class SystemInfoModel extends SystemInfoEntity {
  const SystemInfoModel({
    required super.hostname,
    required super.model,
    required super.system,
    required super.release,
    required super.kernel,
    required super.uptime,
    required super.memory,
    required super.swap,
    required super.loadAverage,
  });
  
  /// 从 JSON 创建
  factory SystemInfoModel.fromJson(Map<String, dynamic> json) {
    return SystemInfoModel(
      hostname: json['hostname'] as String? ?? '',
      model: json['model'] as String? ?? '',
      system: json['system'] as String? ?? '',
      release: json['release'] as String? ?? '',
      kernel: json['kernel'] as String? ?? '',
      uptime: json['uptime'] as int? ?? 0,
      memory: json['memory'] as Map<String, dynamic>? ?? {},
      swap: json['swap'] as Map<String, dynamic>? ?? {},
      loadAverage: (json['load'] as List<dynamic>?)
          ?.map((e) => (e as num).toDouble())
          .toList() ?? [0.0, 0.0, 0.0],
    );
  }
  
  /// 转换为 JSON
  Map<String, dynamic> toJson() {
    return {
      'hostname': hostname,
      'model': model,
      'system': system,
      'release': release,
      'kernel': kernel,
      'uptime': uptime,
      'memory': memory,
      'swap': swap,
      'load': loadAverage,
    };
  }
  
  /// 转换为实体
  SystemInfoEntity toEntity() {
    return SystemInfoEntity(
      hostname: hostname,
      model: model,
      system: system,
      release: release,
      kernel: kernel,
      uptime: uptime,
      memory: memory,
      swap: swap,
      loadAverage: loadAverage,
    );
  }
}
