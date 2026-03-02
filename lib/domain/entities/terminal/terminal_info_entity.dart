import 'package:op_assistant/domain/entities/terminal/dhcp_v4_lease_entity.dart';
import 'package:op_assistant/domain/entities/terminal/dhcp_v6_lease_entity.dart';
import 'package:op_assistant/domain/entities/terminal/wireless_device_entity.dart';

class TerminalInfoEntity {
  List<WirelessDeviceEntity> wirelessDevices;
  List<DhcpV4LeaseEntity> dhcpV4Leases;
  List<DhcpV6LeaseEntity> dhcpV6Leases;

  TerminalInfoEntity({
    required this.wirelessDevices,
    required this.dhcpV4Leases,
    required this.dhcpV6Leases
  });

  // 手动实现 copyWith
  TerminalInfoEntity copyWith({
    List<WirelessDeviceEntity>? wirelessDevices,
    List<DhcpV4LeaseEntity>? dhcpV4Leases,
    List<DhcpV6LeaseEntity>? dhcpV6Leases,
  }) {
    return TerminalInfoEntity(
      wirelessDevices: wirelessDevices ?? this.wirelessDevices,
      dhcpV4Leases: dhcpV4Leases ?? this.dhcpV4Leases,
      dhcpV6Leases: dhcpV6Leases ?? this.dhcpV6Leases,
    );
  }
}