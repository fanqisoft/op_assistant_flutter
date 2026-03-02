class NetworkStatusEntity {
  String wanIp;
  String lanIp;
  String gateway;
  String dns;


  NetworkStatusEntity({
    this.wanIp = "",
    this.lanIp = "",
    this.gateway = "",
    this.dns = "",
  });
}