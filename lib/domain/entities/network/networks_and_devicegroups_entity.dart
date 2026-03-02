import 'package:op_assistant/domain/entities/network/device_group_entity.dart';
import 'package:op_assistant/domain/entities/network/network_interface_entity.dart';

class NetworksAndDeviceGroupsEntity {
  List<NetworkInterfaceEntity> networkList;
  List<DeviceGroupEntity> deviceGroupList;

  NetworksAndDeviceGroupsEntity({
    required this.networkList,
    required this.deviceGroupList
  });
}