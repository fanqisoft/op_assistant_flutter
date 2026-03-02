import 'package:equatable/equatable.dart';
import 'package:op_assistant/domain/entities/main/system_status_entity.dart';
import 'device info_entity.dart';
import 'disk_info_entity.dart';
import 'network_status_entity.dart';

class OverviewInfoEntity extends Equatable{
  final DeviceInfoEntity deviceInfo;
  final List<DiskInfoEntity> diskInfo;
  final NetworkStatusEntity networkStatus;
  final SystemStatusEntity systemStatus;

  const OverviewInfoEntity({
    required this.deviceInfo,
    required this.diskInfo,
    required this.networkStatus,
    required this.systemStatus,
  });

  /// 复制并修改部分属性
  OverviewInfoEntity copyWith({
    required DeviceInfoEntity deviceInfo,
    required List<DiskInfoEntity> diskInfo,
    required NetworkStatusEntity networkStatus,
    required SystemStatusEntity systemStatus,
  }) {
    return OverviewInfoEntity(
      deviceInfo: deviceInfo ?? this.deviceInfo,
      diskInfo: diskInfo ?? this.diskInfo,
      networkStatus: networkStatus ?? this.networkStatus,
      systemStatus: systemStatus ?? this.systemStatus,
    );
  }

  @override
  List<Object?> get props => [
    deviceInfo,
    diskInfo,
    networkStatus,
    systemStatus,
  ];
}