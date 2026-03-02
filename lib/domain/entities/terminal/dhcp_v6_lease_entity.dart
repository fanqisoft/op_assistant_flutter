// DHCPv4租约模型
class DhcpV6LeaseEntity {
  final String mac;
  final String hostname;
  final String ip;
  final String leaseTime;

  DhcpV6LeaseEntity({
    required this.mac,
    required this.hostname,
    required this.ip,
    required this.leaseTime,
  });
}