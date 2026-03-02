import '../network/device_entity.dart';

class DeviceGroupEntity {
  final String type;
  final String label;
  final int count;
  final List<DeviceEntity> devices;

  DeviceGroupEntity({
    required this.type,
    required this.label,
    required this.count,
    required this.devices,
  });
}