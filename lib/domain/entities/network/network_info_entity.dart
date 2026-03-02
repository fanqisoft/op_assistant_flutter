import 'package:op_assistant/domain/entities/network/wireless_radio_entity.dart';
import 'device_group_entity.dart';
import 'network_interface_entity.dart';

class NetworkInfoEntity {
  List<NetworkInterfaceEntity> networkList;
  List<DeviceGroupEntity> deviceGroupList;
  List<WirelessRadioEntity> wirelessDevices;
  NetworkInfoEntity({
    required this.networkList,
    required this.deviceGroupList,
    required this.wirelessDevices,
  });
}