// DHCPv4租约模型
class DhcpV4LeaseEntity {
  final String mac;
  final String hostname;
  final String ip;
  final String leaseTime;

  DhcpV4LeaseEntity({
    required this.mac,
    required this.hostname,
    required this.ip,
    required this.leaseTime,
  });
}