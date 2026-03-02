class DeviceEntity {
  final String name;
  final bool up;
  final String macaddr;
  final String devtype;
  final List<dynamic> ports;
  final dynamic speed; // 可能是 int 或 String
  final int mtu;
  final int rxBytes;
  final int rxPackets;
  final int txBytes;
  final int txPackets;

  DeviceEntity({
    required this.name,
    required this.up,
    this.macaddr = '',
    this.devtype = '',
    this.ports = const [],
    this.speed = '',
    this.mtu = 0,
    this.rxBytes = 0,
    this.rxPackets = 0,
    this.txBytes = 0,
    this.txPackets = 0,
  });
}