class SystemStatusEntity {
  String cpuUsage;
  String cpuLoad;
  String memoryUsage;
  String memoryDetail;
  String memoryCache;
  String memoryCacheDetail;
  String memoryCachePercent;
  String hostname;
  String architecture;
  String target;
  String kernel;
  String temperature;
  String localtime;
  String uptime;
  String onlineUsers;
  String connections;
  String connectionsDetail;
  String connectionsPercent;

  SystemStatusEntity({
    this.cpuUsage = '0%',
    this.cpuLoad = '0.00 0.00 0.00',
    this.memoryUsage = '0%',
    this.memoryDetail = '0MB / 0MB',
    this.memoryCache = '0MB',
    this.memoryCacheDetail = '0MB / 0MB',
    this.memoryCachePercent = '0%',
    this.hostname = '--',
    this.architecture = '--',
    this.target = '--',
    this.kernel = '--',
    this.temperature = '--',
    this.localtime = '--',
    this.uptime = '0',
    this.onlineUsers = '0',
    this.connections = '0',
    this.connectionsDetail = '0 / 0',
    this.connectionsPercent = '0%'
  });
}