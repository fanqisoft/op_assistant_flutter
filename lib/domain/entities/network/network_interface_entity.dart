class NetworkInterfaceEntity {
  final String name;
  final String proto;
  final int uptime;
  final String l3Device;
  final String mac;
  final int rxBytes;
  final int rxPackets;
  final int txBytes;
  final int txPackets;
  final String ipv4;
  final List<String> ipv6List;
  final List<String> ipv6PdList;
  final List<String> pdAssignList;
  final String gateway;
  final List<dynamic> dnsList;

  NetworkInterfaceEntity({
    required this.name,
    this.proto = '',
    this.uptime = 0,
    this.l3Device = '',
    this.mac = '-',
    this.rxBytes = 0,
    this.rxPackets = 0,
    this.txBytes = 0,
    this.txPackets = 0,
    this.ipv4 = '',
    this.ipv6List = const [],
    this.ipv6PdList = const [],
    this.pdAssignList = const [],
    this.gateway = '',
    this.dnsList = const [],
  });
}