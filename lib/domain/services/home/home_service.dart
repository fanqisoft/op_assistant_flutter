import 'package:fpdart/fpdart.dart';
import 'package:op_assistant/core/extension/either_extension.dart';
import 'package:op_assistant/domain/entities/main/device%20info_entity.dart';
import 'package:op_assistant/domain/entities/main/disk_info_entity.dart';
import 'package:op_assistant/domain/entities/main/network_status_entity.dart';
import 'package:op_assistant/domain/entities/main/overview_info_entity.dart';
import 'package:op_assistant/domain/entities/main/system_status_entity.dart';
import 'package:op_assistant/domain/repositories/home/home_repository.dart';
import 'package:op_assistant/utils/tools.dart';

import '../../../core/error/failures.dart';

class HomeService {
  final HomeRepository _homeRepository;

  HomeService({required HomeRepository homeRepository}): _homeRepository = homeRepository;

  Future<Either<Failure, OverviewInfoEntity>> getOverviewInfo() async {

    var responseList = await _homeRepository.getOverviewInfo().unwrap();

    var deviceTemp = Tools.convertResponse(responseList[0]);
    var systemTemp = Tools.convertResponse(responseList[1]);
    var cpuTemp = Tools.convertResponse(responseList[2]);
    var userTemp = Tools.convertResponse(responseList[3]);
    var connectionsResTemp = Tools.convertResponse(responseList[4]);
    var maxConnectionsResTemp = Tools.convertResponse(responseList[5]);
    var networkInterfaceResTemp = Tools.convertResponse(responseList[6]);
    var tempRes = Tools.convertResponse(responseList[7]);
    var diskResTemp = Tools.convertResponse(responseList[8]);

    var convertMemoryInfo = _convertMemoryInfo(systemTemp['memory']);
    var connections = connectionsResTemp['data']?.trim() ?? "0";
    var maxConnections = maxConnectionsResTemp['data']?.trim() ?? '0';
    DeviceInfoEntity _deviceInfo = DeviceInfoEntity(
        model: deviceTemp['model'],
        version: deviceTemp['release']['description'],
        cpu: deviceTemp['system'] ?? "--",
        kernel:deviceTemp['kernel'] ?? "--"
    );

    SystemStatusEntity _systemStatus = SystemStatusEntity(
      hostname: deviceTemp['hostname'] ?? "--",
      architecture: deviceTemp['system'] ?? "--",
      kernel: deviceTemp['kernel'] ?? "--",
      target: deviceTemp['release']["target"] ?? "--",
      memoryUsage: convertMemoryInfo.memoryUsage,
      memoryDetail: convertMemoryInfo.memoryDetail,
      memoryCache: convertMemoryInfo.memoryCache,
      memoryCachePercent: convertMemoryInfo.memoryCachePercent,
      memoryCacheDetail: convertMemoryInfo.memoryCacheDetail,
      cpuLoad: _convertCpuLoad(systemTemp['load']),
      localtime: _convertLocalTime(systemTemp['localtime']),
      uptime: _convertUptime(systemTemp['uptime']),
      cpuUsage: _convertCpuUsage(cpuTemp),
      onlineUsers:userTemp['onlineusers']?.toString() ?? "0",
      connections: connections,
      connectionsDetail: "${connections} / ${maxConnections}",
      temperature: tempRes['tempinfo'] ?? '--',
    );

    if(int.parse(maxConnections) > 0){
      _systemStatus.connectionsPercent = "${((int.parse(connections) / int.parse(maxConnections)) * 100).round().toString()}%";
    }else{
      _systemStatus.connectionsPercent = '0%';
    }

    NetworkStatusEntity networkStatus = NetworkStatusEntity(
      wanIp: "",
      lanIp: "",
      gateway: "",
      dns: "",
    );

    var interfaces = networkInterfaceResTemp['interface'] as List;

    if(interfaces != null && interfaces.isNotEmpty){
      for (var interface in interfaces) {
        if (interface['interface'] == 'wan') {
          var wanInfo = _parseWANInterface(interface);
          networkStatus.wanIp = wanInfo.wanIp;
          networkStatus.gateway = wanInfo.gateway;
          networkStatus.dns = wanInfo.dns;
        }
        else if(interface['interface'] == 'lan'){
          var lanInfo = _parseLANInterface(interface);
          networkStatus.lanIp = lanInfo.lanIp;
        }
      }
    }

    List<DiskInfoEntity> diskInfoList = _processDiskInfo(diskResTemp['result']);

    return Right(
      OverviewInfoEntity(
        deviceInfo: _deviceInfo,
        systemStatus: _systemStatus,
        networkStatus: networkStatus,
        diskInfo: diskInfoList
      )
    );
  }

  ({String memoryUsage,String memoryDetail,String memoryCache,String memoryCachePercent,String memoryCacheDetail}) _convertMemoryInfo(Map<String,dynamic> memoryInfo){
    if(memoryInfo == null || memoryInfo.isEmpty){
      return (memoryUsage:"--",memoryDetail:"--",memoryCache:"--",memoryCachePercent:"--",memoryCacheDetail:"--");
    }
    String memoryUsage = "--",memoryDetail = "--",memoryCache = "--",memoryCachePercent = "--",memoryCacheDetail = "--";
    var used = (memoryInfo["total"] as int) - (memoryInfo["available"] as int);
    var usage = ((used / (memoryInfo["total"] as int)) * 100).round();
    memoryUsage = "$usage%";
    memoryDetail = "${Tools.formatBytes(used)} / ${Tools.formatBytes(memoryInfo["total"])}";

    if(memoryInfo.containsKey("cached")){
      memoryCache = "${Tools.formatBytes(memoryInfo["cached"])}";
      var cacheUsage = (((memoryInfo["cached"] as int) / (memoryInfo["total"] as int)) * 100).round();
      memoryCachePercent = "$cacheUsage%";
      memoryCacheDetail = "${Tools.formatBytes(memoryInfo["cached"])} / ${Tools.formatBytes(memoryInfo["total"])}";
    }
    return (memoryUsage:memoryUsage,memoryDetail:memoryDetail,memoryCache:memoryCache,memoryCachePercent:memoryCachePercent,memoryCacheDetail:memoryCacheDetail);
  }

  ({String wanIp, String gateway, String dns}) _parseWANInterface(Map<String, dynamic> wanData) {
    String wanIp = '', gateway = '', dns = '';
    // 1. 解析 IPv4 地址和掩码
    if (wanData['ipv4-address'] != null && (wanData['ipv4-address'] as List).isNotEmpty) {
      final ipInfo = wanData['ipv4-address'][0];
      wanIp = "${ipInfo['address']}/${ipInfo['mask']}";
    }

    // 2. 解析网关 (Gateway)
    if (wanData['route'] != null && (wanData['route'] as List).isNotEmpty) {
      for (var route in wanData['route']) {
        if (route['target'] == '0.0.0.0' && (route['mask'] == 0 || route['mask'] == '0')) {
          gateway = route['nexthop'];
          break; // 找到默认网关后跳出循环
        }
      }
    }

    // 3. 解析 DNS 服务器（取前两个）
    if (wanData['dns-server'] != null && (wanData['dns-server'] as List).isNotEmpty) {
      List dnsList = wanData['dns-server'];
      dns = dnsList.take(2).join(', ');
    }
    return (wanIp:wanIp,gateway:gateway,dns:dns);
  }

  ({String lanIp,}) _parseLANInterface(Map<String, dynamic> lanData) {
    String lanIp = '';
    // 检查是否存在 ipv4-address 键，且其内容不为空
    if (lanData['ipv4-address'] != null && (lanData['ipv4-address'] as List).isNotEmpty) {
      // 获取第一个 IP 信息
      final ipInfo = lanData['ipv4-address'][0];
      lanIp = "${ipInfo['address']}/${ipInfo['mask']}";
    }
    return (lanIp:lanIp,);
  }

  String _convertCpuLoad(dynamic load){
    if(load != null && load is List && load.isNotEmpty && load.length >= 3){
      var load1 =  (load[0] / 65536).toStringAsFixed(2);
      var load5 =  (load[1] / 65536).toStringAsFixed(2);
      var load15 =  (load[2] / 65536).toStringAsFixed(2);
      return "$load1 $load5 $load15";
    }
    return "--";
  }

  String _convertLocalTime(dynamic localtime) {
    if (localtime != null && localtime is int) {
      // 1. 将秒转为 DateTime (UTC)
      final utcDate = DateTime.fromMillisecondsSinceEpoch(localtime * 1000, isUtc: true);

      // 2. 偏移 8 小时
      final beijingDate = utcDate.subtract(const Duration(hours: 8));

      // 3. 格式化字符串
      String year = beijingDate.year.toString();
      String month = beijingDate.month.toString().padLeft(2, '0');
      String day = beijingDate.day.toString().padLeft(2, '0');
      String hours = beijingDate.hour.toString().padLeft(2, '0');
      String minutes = beijingDate.minute.toString().padLeft(2, '0');
      String seconds = beijingDate.second.toString().padLeft(2, '0');

      return "$year-$month-$day $hours:$minutes:$seconds";
    }
    return "--";
  }

  String _convertUptime(dynamic uptime) {
    if (uptime != null && uptime is int) {
      final duration = Duration(seconds: uptime);

      final days = duration.inDays;
      final hours = duration.inHours.remainder(24);
      final minutes = duration.inMinutes.remainder(60);
      final seconds = duration.inSeconds.remainder(60);

      List<String> parts = [];

      if (days > 0) parts.add('${days}d');
      if (hours > 0 || days > 0) parts.add('${hours}h');
      if (minutes > 0 || hours > 0 || days > 0) parts.add('${minutes}m');
      parts.add('${seconds}s');

      return parts.join(' ');
    }
    return '--';
  }

  String _convertCpuUsage(Map<String,dynamic> cpuRes){
    if (cpuRes != null && cpuRes.length >= 1) {
      String cpuUsage = cpuRes['cpuusage']?.toString() ?? '0%';

      if (cpuUsage.contains('CPU:') && cpuUsage.contains('%')) {
        // 匹配 CPU: 后紧跟的数字
        final cpuMatch = RegExp(r'CPU:\s*(\d+)%').firstMatch(cpuUsage);
        if (cpuMatch != null) {
          cpuUsage = '${cpuMatch.group(1)}%';
        }
      } else if (cpuUsage.contains('%')) {
        // 匹配任意数字百分比
        final percentMatch = RegExp(r'(\d+)%').firstMatch(cpuUsage);
        if (percentMatch != null) {
          cpuUsage = '${percentMatch.group(1)}%';
        }
      }
      return cpuUsage;
    }
    return "--";
  }

  List<DiskInfoEntity> _processDiskInfo(dynamic mountPoints) {
    // 1. 类型检查
    if (mountPoints == null || mountPoints is! List) {
      return List.empty();
    }

    // 2. 数据转换与映射
    List<DiskInfoEntity> processedList = mountPoints.map((mount) {
      // 确保 mount 是 Map 类型且处理空值
      final data = mount as Map<String, dynamic>;

      final int totalSize = data['size'] ?? 0;
      final int freeSize = data['free'] ?? 0;
      final int usedSize = totalSize - freeSize;

      // 计算百分比
      final int usagePercent = totalSize > 0
          ? ((usedSize / totalSize) * 100).round()
          : 0;

      return DiskInfoEntity(
        device: data['device'] ?? '--',
        mount: data['mount'] ?? '--',
        totalSize: Tools.formatBytes(totalSize),
        usedSize: Tools.formatBytes(usedSize),
        freeSize: Tools.formatBytes(freeSize),
        usagePercent: usagePercent.toString(),
      );
    }).toList();

    // 3. 过滤逻辑
    final filteredList = processedList.where((disk) => disk.mount != '/' && disk.mount != '/dev').toList();

    // 4. 排序逻辑
    filteredList.sort((a, b) {
      if (a.mount == '/overlay') return -1;
      if (b.mount == '/overlay') return 1;
      if (a.mount == '/tmp') return -1;
      if (b.mount == '/tmp') return 1;

      return 0;
    });

    return filteredList;
  }
}