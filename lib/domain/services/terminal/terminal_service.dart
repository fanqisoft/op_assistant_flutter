import 'package:fpdart/fpdart.dart';
import 'package:op_assistant/core/extension/either_extension.dart';
import 'package:op_assistant/domain/entities/terminal/dhcp_v4_lease_entity.dart';
import 'package:op_assistant/domain/entities/terminal/dhcp_v6_lease_entity.dart';
import 'package:op_assistant/domain/entities/terminal/wireless_device_entity.dart';
import 'package:op_assistant/domain/repositories/terminal/terminal_repository.dart';

import '../../../core/error/failures.dart';
import '../../../utils/tools.dart';
import '../../entities/terminal/terminal_info_entity.dart';

class TerminalService {

  final TerminalRepository _terminalRepository;


  TerminalService({required TerminalRepository terminalRepository}): _terminalRepository = terminalRepository;

  // 获取无线终端信息【已验证】
  Future<Either<Failure, TerminalInfoEntity>> getTerminalInfo() async {
    var temp = await _terminalRepository.getWirelessDevicesAndDHCPLeases().unwrap() as List<dynamic>;
    var radios = Tools.convertResponse(temp[0]);
    var dhcpLeases = Tools.convertResponse(temp[1]);

    List<Map<String, String>> interfaces = [];
    Map<String, dynamic> wirelessIfBandMap = {};
    List<WirelessDeviceEntity> wirelessClients = [];
    List<DhcpV4LeaseEntity> dhcpv4LeaseList = [];
    List<DhcpV6LeaseEntity> dhcpv6LeaseList = [];

    for (var radio  in radios.values) {
      // 提取 band，处理 radio.config.band
      String band = '-';
      String bandFull = '-';
      if (radio['config'] != null && radio['config']['band'] != null) {
        band = radio['config']['band'].toString().toUpperCase();
        bandFull = Tools.getWifiBand(radio['interfaces'][0]['iwinfo']['frequency']);
      }

      // 处理 radio.interfaces 数组
      final ifaces = radio['interfaces'];
      if (ifaces != null && ifaces is List) {
        for (var iface in ifaces) {
          final String? ifname = iface['ifname'];
          if (ifname != null) {
            // 存入列表
            interfaces.add({
              'ifname': ifname,
              'band': band,
              'bandFull': bandFull
            });

            wirelessIfBandMap[ifname] = bandFull;
          }
        }
      }
    }

    final dhcpv4 = dhcpLeases['dhcp_leases'];
    final dhcpv6 = dhcpLeases['dhcp6_leases'];

    // 2. 构建 MAC 到 Hostname 的映射表
    final Map<String, String> macToHostname = {};

    // 合并 dhcpv4 和 dhcpv6 的逻辑
    for (var item in dhcpv4) {
      if (item['macaddr'] != null) {
        macToHostname[item['macaddr'].toUpperCase()] = item['hostname'] ?? '';
      }
      dhcpv4LeaseList.add(
          DhcpV4LeaseEntity(
              mac: item["macaddr"],
              hostname: item["hostname"] ?? '--',
              ip: item["ipaddr"],
              leaseTime: Tools.formatLeaseTime(item["expires"])
          )
      );
    }

    for (var item in dhcpv6) {
      if (item['macaddr'] != null) {
        macToHostname[item['macaddr'].toUpperCase()] = item['hostname'] ?? '';
      }
      dhcpv6LeaseList.add(
          DhcpV6LeaseEntity(
              mac: item["macaddr"],
              hostname: item["hostname"] ?? '--',
              ip: item["ipaddr"],
              leaseTime: Tools.formatLeaseTime(item["expires"])
          )
      );
    }

    List<String> ifnames =  interfaces.map((m){
      return m['ifname']!;
    }).toList();

    List allClients = [];


    var clients = await _getClientsByInterfaces(ifnames);
    allClients.addAll(clients.map((c) {
      final mac = (c['mac'] ?? '').toUpperCase();
      return {
        ...c, // 假设 c 是一个 Map
        'hostname': macToHostname[mac] ?? '',
        'band':wirelessIfBandMap[c['ifname']] ?? '',
      };
    }).toList());

    // 5. 赋值结果
    wirelessClients = allClients.map((c){
      return WirelessDeviceEntity(
        mac: c['mac'],
        hostname: c['hostname'],
        signal: '${c['signal'].toString()}dBm',
        connectedTime: _connectTimeFormatTime(c['connected_time']),
        rxRate: _formatSingleRate(c['rx']),
        txRate: _formatSingleRate(c['tx']),
        interface: c['ifname'],
        band: c['band'],
      );
    }).toList();

    return Right(TerminalInfoEntity(
      wirelessDevices: wirelessClients,
      dhcpV4Leases: dhcpv4LeaseList,
      dhcpV6Leases: dhcpv6LeaseList,
    ));
  }


  Future<Either<Failure, TerminalInfoEntity>> getTerminalNoDeviceInfo() async {
    var temp = await _terminalRepository.getDHCPLeases().unwrap() as List<dynamic>;
    var dhcpLeases = Tools.convertResponse(temp[0]);
    List<DhcpV4LeaseEntity> dhcpv4LeaseList = [];
    List<DhcpV6LeaseEntity> dhcpv6LeaseList = [];
    final dhcpv4 = dhcpLeases['dhcp_leases'];
    final dhcpv6 = dhcpLeases['dhcp6_leases'];


    // 合并 dhcpv4 和 dhcpv6 的逻辑
    for (var item in dhcpv4) {
      dhcpv4LeaseList.add(
          DhcpV4LeaseEntity(
              mac: item["macaddr"],
              hostname: item["hostname"] ?? '--',
              ip: item["ipaddr"],
              leaseTime: Tools.formatLeaseTime(item["expires"])
          )
      );
    }

    for (var item in dhcpv6) {
      dhcpv6LeaseList.add(
          DhcpV6LeaseEntity(
              mac: item["macaddr"],
              hostname: item["hostname"] ?? '--',
              ip: item["ipaddr"],
              leaseTime: Tools.formatLeaseTime(item["expires"])
          )
      );
    }

    return Right(TerminalInfoEntity(
      wirelessDevices: [],
      dhcpV4Leases: dhcpv4LeaseList,
      dhcpV6Leases: dhcpv6LeaseList,
    ));
  }

  // 移除客户端连接
  Future<Either<Failure, void>> kickClient(WirelessDeviceEntity device) async => await _terminalRepository.kickClient(device);

  // 根据网络接口获取客户端已验证[多个网络接口]
  Future<List<Map<String,dynamic>>> _getClientsByInterfaces(List<String> ifnames) async {
    var temp = await _terminalRepository.getClientsByInterfaces(ifnames).unwrap();
    List<Map<String,dynamic>> res = [];
    for (var (index,item) in (temp as List).indexed) {
      for(var item2 in (item['result'][1]['results'] as List)){
        item2['ifname'] = ifnames[index];
        res.add(item2);
      }
    }
    return res;
  }

  // 根据网络接口获取客户端已验证
  Future<List<dynamic>> _getClientsByInterface(String ifname) async {
    var clients =  await _terminalRepository.getClientsByInterface(ifname).unwrap();
    return clients[0]['result'][1]['results'];
  }

  String _connectTimeFormatTime(int s) {
    // 计算天、时、分、秒
    final int d = s ~/ 86400;           // ~/ 是取整除法
    final int h = (s % 86400) ~/ 3600;
    final int m = (s % 3600) ~/ 60;
    final int sec = s % 60;

    List<String> parts = [];

    if (d > 0) {
      parts.add('${d}d');
    }

    // 逻辑：如果有天数，即使小时为0也要显示；或者小时本身大于0
    if (h > 0 || d > 0) {
      parts.add('${h}h');
    }

    // 逻辑：如果有天或时，即使分钟为0也要显示；或者分钟本身大于0
    if (m > 0 || h > 0 || d > 0) {
      parts.add('${m}m');
    }

    // 秒总是显示
    parts.add('${sec}s');

    // 用空格连接并去除首尾空格
    return parts.join(' ').trim();
  }

  String _formatSingleRate(Map<String, dynamic> info) {
    // 处理速率：除以 1000 并保留一位小数
    final dynamic rawRate = info['rate'];
    final String rate = (rawRate is num)
        ? (rawRate / 1000).toStringAsFixed(1)
        : '-';

    // 频率信息
    final dynamic rawMhz = info['mhz'];
    final String mhz = (rawMhz != null) ? "${rawMhz}MHz" : '';

    // 判定无线协议类型 (MCS Type)
    String mcsType = '';
    if (info['ht'] == true) {
      mcsType = 'ht';
    } else if (info['vht'] == true) {
      mcsType = 'vht';
    } else if (info['he'] == true) {
      mcsType = 'he';
    } else if (info['eht'] == true) {
      mcsType = 'eht';
    }

    // 拼接 MCS 字符串
    String mcsStr = '';
    final dynamic mcsValue = info['mcs'];
    if (mcsValue is num && mcsType.isNotEmpty) {
      mcsStr = '$mcsType-mcs$mcsValue';
    }

    // 组合最终字符串
    String result = '$rate Mbit/s';
    if (mhz.isNotEmpty) result += ' $mhz';
    if (mcsStr.isNotEmpty) result += ' $mcsStr';

    return result;
  }
}