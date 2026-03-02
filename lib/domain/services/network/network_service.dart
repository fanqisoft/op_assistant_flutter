import 'package:fpdart/fpdart.dart';
import 'package:op_assistant/core/extension/either_extension.dart';
import 'package:op_assistant/domain/entities/network/network_info_entity.dart';
import 'package:op_assistant/domain/entities/network/network_interface_entity.dart';
import 'package:op_assistant/domain/entities/network/wireless_radio_interface_entity.dart';
import 'package:op_assistant/domain/repositories/network/network_repository.dart';

import '../../../core/error/failures.dart';
import '../../../utils/tools.dart';
import '../../entities/network/device_entity.dart';
import '../../entities/network/device_group_entity.dart';
import '../../entities/network/networks_and_devicegroups_entity.dart';
import '../../entities/network/wireless_radio_entity.dart';

class NetworkService {

  NetworkRepository _networkRepository;
  NetworkService({required NetworkRepository networkRepository })
      : _networkRepository = networkRepository;

  Future<Either<Failure, NetworkInfoEntity>> getNetworkInfo() async{
    var temp = await _networkRepository.getNetworkInfo().unwrap();
    var interfacesInfo = Tools.convertResponse(temp[0]);
    var networkDeviceInfo = Tools.convertResponse(temp[1]);
    // var deviceStatusInfo = Tools.convertResponse(temp[2]); 接口响应errer
    var wirelessDevicesInfo = Tools.convertResponse(temp[3]);

    List<dynamic> interfaces = interfacesInfo['interface'];
    Map<String, dynamic> deviceMap = networkDeviceInfo;


    // 2. 处理主接口列表 (Filter + Map)
    List<NetworkInterfaceEntity> interfaceList = interfaces
        .where((i) => i['interface'] != 'loopback' && i['up'] != false)
        .map((i) => _mapToModel(i, deviceMap))
        .toList();

    // 3. 特殊处理 Loopback (对应 JS 的 loopbackIface 逻辑)
    final loopbackData = interfaces.firstWhere(
          (i) => i['interface'] == 'loopback',
      orElse: () => null,
    );

    if (loopbackData != null) {
      interfaceList.add(_mapToModel(loopbackData, deviceMap));
    }

    var deviceGroups = _generateDeviceGroups(deviceMap);
    var wirelessDevices = _generateWirelessDevices(wirelessDevicesInfo);
    return Right(NetworkInfoEntity(
      networkList: interfaceList,
      deviceGroupList: deviceGroups,
      wirelessDevices: wirelessDevices,
    ));
  }


  // 网络页面获取数据
  Future<Either<Failure, NetworksAndDeviceGroupsEntity>> getNetworksAndDeviceGroupsInfo() async{
    var temp = await _networkRepository.getNetworksAndDeviceGroupsInfo().unwrap();
    var interfacesInfo = Tools.convertResponse(temp[0]);
    var networkDeviceInfo = Tools.convertResponse(temp[1]);
    // var deviceStatusInfo = Tools.convertResponse(temp[2]); 接口响应errer

    List<dynamic> interfaces = interfacesInfo['interface'];
    Map<String, dynamic> deviceMap = networkDeviceInfo;


    // 2. 处理主接口列表 (Filter + Map)
    List<NetworkInterfaceEntity> interfaceList = interfaces
        .where((i) => i['interface'] != 'loopback' && i['up'] != false)
        .map((i) => _mapToModel(i, deviceMap))
        .toList();

    // 3. 特殊处理 Loopback (对应 JS 的 loopbackIface 逻辑)
    final loopbackData = interfaces.firstWhere(
          (i) => i['interface'] == 'loopback',
      orElse: () => null,
    );

    if (loopbackData != null) {
      interfaceList.add(_mapToModel(loopbackData, deviceMap));
    }

    var deviceGroups = _generateDeviceGroups(deviceMap);
    return Right(NetworksAndDeviceGroupsEntity(
      networkList: interfaceList,
      deviceGroupList: deviceGroups,
    ));
  }

  Future<Either<Failure, List<WirelessRadioEntity>>> getWirelessDevicesInfo() async{
    var temp = await _networkRepository.getWirelessDevicesInfo().unwrap();
    var wirelessDevicesInfo = Tools.convertResponse(temp[0]);
    return Right(_generateWirelessDevices(wirelessDevicesInfo));
  }

  // 辅助转换函数，避免重复代码
  NetworkInterfaceEntity _mapToModel(dynamic i, Map<String, dynamic> deviceMap) {
    // IPv4 处理
    String ipv4 = '';
    if (i['ipv4-address'] != null && i['ipv4-address'] is List && i['ipv4-address'].isNotEmpty) {
      final ip = i['ipv4-address'][0];
      ipv4 = "${ip['address']}/${ip['mask']}";
    }

    // IPv6 处理
    List<String> ipv6List = (i['ipv6-address'] as List? ?? [])
        .map((ip6) => "${ip6['address']}/${ip6['mask']}")
        .toList();

    // IPv6 PD 处理
    List<String> ipv6PdList = (i['ipv6-prefix'] as List? ?? [])
        .map((pd) => (pd['address'] != null && pd['mask'] != null) ? "${pd['address']}/${pd['mask']}" : "")
        .where((s) => s.isNotEmpty)
        .toList();

    // IPv6 PD Assignment 处理
    List<String> pdAssignList = (i['ipv6-prefix-assignment'] as List? ?? [])
        .map((pda) {
      var addrObj = pda['local-address'] ?? pda;
      if (addrObj['address'] != null && addrObj['mask'] != null) {
        return "${addrObj['address']}/${addrObj['mask']}";
      }
      return "";
    })
        .where((s) => s.isNotEmpty)
        .toList();

    // DNS 处理
    List<dynamic> dnsList = i['dns-server'] is List ? i['dns-server'] : [];

    // 关联 Device 统计数据
    final dev = deviceMap[i['l3_device']];
    String mac = dev?['mac'] ?? '-';
    int rxBytes = dev?['stats']?['rx_bytes'] ?? 0;
    int rxPackets = dev?['stats']?['rx_packets'] ?? 0;
    int txBytes = dev?['stats']?['tx_bytes'] ?? 0;
    int txPackets = dev?['stats']?['tx_packets'] ?? 0;

    // 网关处理
    String gateway = '';
    if (i['route'] is List) {
      final routes = i['route'] as List;
      final gw = routes.firstWhere(
            (r) => r['target'] == '0.0.0.0' && r['mask'] == 0,
        orElse: () => null,
      );
      if (gw != null && gw['nexthop'] != null) {
        gateway = gw['nexthop'];
      }
    }

    return NetworkInterfaceEntity(
      name: i['interface'],
      proto: i['proto'] ?? '',
      uptime: i['uptime'] ?? 0,
      l3Device: i['l3_device'] ?? '',
      mac: mac,
      rxBytes: rxBytes,
      rxPackets: rxPackets,
      txBytes: txBytes,
      txPackets: txPackets,
      ipv4: ipv4,
      ipv6List: ipv6List,
      ipv6PdList: ipv6PdList,
      pdAssignList: pdAssignList,
      gateway: gateway,
      dnsList: dnsList,
    );
  }

  List<DeviceGroupEntity> _generateDeviceGroups(Map<String, dynamic> deviceMap) {
    // 1. 定义类型映射 (模拟 JS 的 typeMap 和 $t)
    // 注意：实际开发中建议使用 i18n 生成的变量
    final Map<String, String> typeLabelMap = {
      'bridge': "桥接",    // 对应 network.device_type_bridge
      'ethernet': "以太网", // 对应 network.device_type_ethernet
      'wireless': "无线",   // 对应 network.device_type_wireless
      'vlan': "VLAN",
      'tunnel': "隧道",
      'other': "其他",     // 对应 network.other
    };

    final Map<String, List<DeviceEntity>> groupMap = {};

    // 2. 遍历并分类
    deviceMap.values.forEach((d) {
      // 过滤条件：未启用或回环地址
      if (d['up'] != true || d['name'] == 'lo') return;

      String type = d['devtype'] ?? 'other';
      if (!typeLabelMap.containsKey(type)) type = 'other';

      if (!groupMap.containsKey(type)) groupMap[type] = [];

      groupMap[type]!.add(DeviceEntity(
        name: d['name'] ?? '',
        up: d['up'] ?? false,
        macaddr: d['mac'] ?? '',
        devtype: d['devtype'] ?? '',
        ports: d['ports'] is List ? d['ports'] : [],
        speed: (d['link'] != null && d['link']['speed'] != null) ? d['link']['speed'] : '',
        mtu: d['mtu'] ?? 0,
        rxBytes: d['stats']?['rx_bytes'] ?? 0,
        rxPackets: d['stats']?['rx_packets'] ?? 0,
        txBytes: d['stats']?['tx_bytes'] ?? 0,
        txPackets: d['stats']?['tx_packets'] ?? 0,
      ));
    });

    // 3. 对以太网设备进行特殊排序 (eth 开头的排在前面)
    if (groupMap.containsKey('ethernet')) {
      final ethList = groupMap['ethernet']!.where((dev) => dev.name.startsWith('eth')).toList();
      final otherList = groupMap['ethernet']!.where((dev) => !dev.name.startsWith('eth')).toList();
      groupMap['ethernet'] = [...ethList, ...otherList];
    }

    // 4. 转换为 List 结构并排序
    List<DeviceGroupEntity> groupArr = groupMap.keys.map((type) {
      return DeviceGroupEntity(
        type: type,
        label: typeLabelMap[type] ?? typeLabelMap['other']!,
        count: groupMap[type]!.length,
        devices: groupMap[type]!,
      );
    }).toList();

    // 5. 排序：Bridge（桥接）永远排在最前面
    groupArr.sort((a, b) {
      if (a.type == 'bridge') return -1;
      if (b.type == 'bridge') return 1;
      return 0;
    });

    return groupArr;
  }

  List<WirelessRadioEntity> _generateWirelessDevices(Map<String, dynamic> radios) {
    List<WirelessRadioEntity> wirelessList = radios.keys.map((radioName) {
      final radio = radios[radioName] as Map<String, dynamic>;
      final iw = radio['iwinfo'] as Map<String, dynamic>? ?? {};
      final config = radio['config'] as Map<String, dynamic>? ?? {};
      return WirelessRadioEntity(
        name: radioName,
        chip: (iw['hardware'] != null && iw['hardware']['name'] != null)
            ? iw['hardware']['name']
            : '-',
        // band: (config['band'] != null)
        //     ? config['band'].toString().toUpperCase()
        //     : '-',
        band: (iw['frequency'] != null) ? Tools.getWifiBand(iw['frequency']):'-',
        channel: (iw['channel'] != null) ? iw['channel'].toString() : '-',
        width: (config['htmode'] != null) ? config['htmode'].toString().replaceAll("HE", '') + " MHz" : '-',
        protocols: _formatHwModes(iw['hwmodes_text'], iw['hwmodes']) ?? '-',
        interfaces: (radio['interfaces'] as List? ?? []).map((iface) {
          final ifaceMap = iface as Map<String, dynamic>;
          final ifaceInfo = ifaceMap['iwinfo'] as Map<String, dynamic>? ?? {};
          final ifaceConfig = ifaceMap['config'] as Map<String, dynamic>? ?? {};

          String encryption = "无加密"; // 对应 this.$t('network.no_encryption')

          final enc = ifaceInfo['encryption'] as Map<String, dynamic>?;
          if (enc != null && enc['enabled'] == true) {
            String wpa = '';
            if (enc['wpa'] is List && (enc['wpa'] as List).isNotEmpty) {
              wpa = (enc['wpa'] as List).map((v) {
                if (v == 1) return 'WPA';
                if (v == 2) return 'WPA2';
                if (v == 3) return 'WPA3';
                return v.toString();
              }).join('+');
            }

            String auth = '';
            if (enc['authentication'] is List && (enc['authentication'] as List).isNotEmpty) {
              auth = (enc['authentication'] as List)
                  .map((a) => a.toString().toUpperCase())
                  .join('+');
            }

            String ciphers = '';
            if (enc['ciphers'] is List && (enc['ciphers'] as List).isNotEmpty) {
              ciphers = (enc['ciphers'] as List)
                  .map((c) => c.toString().toUpperCase())
                  .join('/');
            }

            List<String> arr = [];
            if (wpa.isNotEmpty) arr.add(wpa.toUpperCase());
            if (auth.isNotEmpty) arr.add(auth);

            String encStr = arr.join(' ');
            if (ciphers.isNotEmpty) encStr += ' ($ciphers)';

            encryption = encStr.isNotEmpty ? encStr : "已加密"; // 对应 'network.encrypted'
          }

          return WirelessRadioInterfaceEntity(
            ifname: ifaceMap['ifname'],
            ssid: ifaceInfo['ssid'] ?? '-',
            bssid: ifaceInfo['bssid'] ?? '-',
            mode: ifaceInfo['mode'] ?? ifaceConfig['mode'] ?? '-',
            signal: ifaceInfo['signal'] != null ? '${ifaceInfo['signal']} dBm' : '-',
            noise: ifaceInfo['noise'] != null ? '${ifaceInfo['noise']} dBm' : '-',
            bitrate: ifaceInfo['bitrate'] != null
                ? '${(ifaceInfo['bitrate'] / 1000).toStringAsFixed(1)} Mbit/s'
                : '-',
            encryption: encryption
          );
        }).toList()
      );
    }).toList();
    return wirelessList;
  }

  String? _formatHwModes(String? hwmodesText, dynamic hwmodes) {
    if (hwmodesText?.isNotEmpty ?? false) return hwmodesText;

    if (hwmodes is List) {
      return hwmodes.isEmpty
          ? null
          : hwmodes.join(', ').toUpperCase();
    }

    return null;
  }
}