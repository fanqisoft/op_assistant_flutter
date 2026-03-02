// 无线终端设备模型
class WirelessDeviceEntity {
  final String mac;
  final String hostname;
  final String signal;
  final String connectedTime;
  final String rxRate;
  final String txRate;
  final String interface;
  final String band;

  WirelessDeviceEntity({
    required this.mac,
    required this.hostname,
    required this.signal,
    required this.connectedTime,
    required this.rxRate,
    required this.txRate,
    required this.interface,
    required this.band,
  });
}