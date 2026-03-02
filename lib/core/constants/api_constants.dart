/// API 相关常量
class ApiConstants {
  // API 超时时间
  static const Duration connectTimeout = Duration(seconds: 10);
  static const Duration receiveTimeout = Duration(seconds: 10);
  static const int expireSessionidTime = 300;
  
  // API 路径
  static const String sessionPath = '/cgi-bin/luci/rpc';
  static const String ubusPath = '/ubus';
  
  // API 类型
  static const String typeSession = 'session';
  static const String typeLuciRpc = 'luci-rpc';
  static const String typeService = 'service';
  static const String typeSystem = 'system';
  static const String typeFile = 'file';
  
  // API 动作
  static const String actionLogin = 'login';
  static const String actionGetNetworkDevices = 'getNetworkDevices';
  static const String actionGetSystemInfo = 'getSystemInfo';
  static const String actionGetWirelessDevices = 'getWirelessDevices';
  static const String actionGetDHCPLeases = 'getDHCPLeases';
  static const String actionList = 'list';
  static const String actionReboot = 'reboot';
  static const String actionExec = 'exec';
  
  // HTTP Headers
  static const String headerContentType = 'Content-Type';
  static const String headerAccept = 'Accept';
  static const String headerUserAgent = 'User-Agent';
  static const String headerCookie = 'Cookie';
  
  static const String contentTypeJson = 'application/json';
  static const String userAgentValue = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36';
}
