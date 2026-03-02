import 'package:equatable/equatable.dart';

/// 系统信息实体
class SystemInfoEntity extends Equatable {
  final String hostname;
  final String model;
  final String system;
  final String release;
  final String kernel;
  final int uptime;
  final Map<String, dynamic> memory;
  final Map<String, dynamic> swap;
  final List<double> loadAverage;
  
  const SystemInfoEntity({
    required this.hostname,
    required this.model,
    required this.system,
    required this.release,
    required this.kernel,
    required this.uptime,
    required this.memory,
    required this.swap,
    required this.loadAverage,
  });
  
  @override
  List<Object?> get props => [
    hostname,
    model,
    system,
    release,
    kernel,
    uptime,
    memory,
    swap,
    loadAverage,
  ];
}
