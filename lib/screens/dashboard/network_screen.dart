import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/network/device_entity.dart';
import '../../domain/entities/network/device_group_entity.dart';
import '../../domain/entities/network/network_interface_entity.dart';
import '../../domain/entities/network/wireless_radio_entity.dart';
import '../../domain/entities/network/wireless_radio_interface_entity.dart';
import '../../providers/notifier/network_notifier.dart';
import '../../utils/tools.dart';

class NetworkScreen extends ConsumerStatefulWidget {
  const NetworkScreen({super.key});

  @override
  ConsumerState<NetworkScreen> createState() => _NetworkScreenState();
}

class _NetworkScreenState extends ConsumerState<NetworkScreen> {
  @override
  void initState() {
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    // 监听整体网络数据状态
    final networkAsync = ref.watch(networkProvider);

    return networkAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF7B68EE)),
          ),
        ),
        error: (err, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text('错误: $err'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => ref.read(networkProvider.notifier).refreshAll(),
                child: const Text('重试'),
              ),
            ],
          ),
        ),
      data: (data) => DefaultTabController(
        length: 3,
        child: Column(
          children: [
            _buildTabBar(),
            Expanded(
              child: TabBarView(
                children: [
                  _buildInterfacesTab(data.networkList),
                  _buildDevicesTab(data.deviceGroupList),
                  _buildWirelessTab(data.wirelessDevices),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: const TabBar(
        labelColor: Color(0xFF7B68EE),
        unselectedLabelColor: Color(0xFF9E9E9E),
        indicatorColor: Color(0xFF7B68EE),
        indicatorWeight: 3,
        labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        unselectedLabelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
        tabs: [Tab(text: '接口'), Tab(text: '设备'), Tab(text: '无线')],
      ),
    );
  }


  // ==================== 接口标签页 ====================
  Widget _buildInterfacesTab(List<NetworkInterfaceEntity> list) {
    if (list == null || list.isEmpty) {
      return const Center(child: Text('暂无接口数据'));
    }

    return RefreshIndicator(
      onRefresh: () => ref.read(networkProvider.notifier).refreshAll(),
      color: const Color(0xFF7B68EE),
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: list.length,
        itemBuilder: (context, index) {
          final interface = list[index];
          return _buildInterfaceCard(interface);
        },
      ),
    );
  }

  Widget _buildInterfaceCard(NetworkInterfaceEntity interface) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 标题行
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${interface.name}(${interface.l3Device})',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2C2C2C),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8E4F3),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    interface.proto,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF7B68EE),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // 详细信息
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 140,
                    child: Text(
                      '运行时间:',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF9E9E9E),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      Tools.formatLeaseTime(interface.uptime),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF2C2C2C),
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ],
              ),
            ),
            if(interface.mac != null && interface.mac != '-')
            // 详细信息
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 140,
                      child: Text(
                        'MAC:',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF9E9E9E),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        interface.mac,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF2C2C2C),
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ),
                  ],
                ),
              ),
            // 详细信息
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 140,
                    child: Text(
                      '流量(收/发):',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF9E9E9E),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      Tools.formatBytes(interface.rxBytes) + ' / ' + Tools.formatBytes(interface.txBytes),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF2C2C2C),
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 140,
                    child: Text(
                      '数据包(收/发):',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF9E9E9E),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      '${interface.rxPackets.toString()} Pkts.. / ${interface.txPackets.toString()} Pkts..',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF2C2C2C),
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ],
              ),
            ),
            if(interface.ipv4 != null && interface.ipv4 != '')
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 140,
                      child: Text(
                        'IPv4:',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF9E9E9E),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        interface.ipv4,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF2C2C2C),
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ),
                  ],
                ),
              ),
            if(interface.ipv6List != null && interface.ipv6List.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 140,
                      child: Text(
                        'IPv6:',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF9E9E9E),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        // 使内容靠右对齐
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          // 使用 Collection For 遍历列表
                          for (var ip in interface.ipv6List!)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4), // 每一个 IP 之间留点微小间距
                              child: Text(
                                ip,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF2C2C2C),
                                ),
                                textAlign: TextAlign.right,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            if(interface.ipv6PdList != null && interface.ipv6PdList.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 140,
                      child: Text(
                        'IPv6-PD:',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF9E9E9E),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        // 使内容靠右对齐
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          // 使用 Collection For 遍历列表
                          for (var ip in interface.ipv6PdList!)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4), // 每一个 IP 之间留点微小间距
                              child: Text(
                                ip,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF2C2C2C),
                                ),
                                textAlign: TextAlign.right,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            if(interface.pdAssignList != null && interface.pdAssignList.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 140,
                      child: Text(
                        'IPv6-PD-Assign:',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF9E9E9E),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        // 使内容靠右对齐
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          // 使用 Collection For 遍历列表
                          for (var ip in interface.pdAssignList!)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4), // 每一个 IP 之间留点微小间距
                              child: Text(
                                ip,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF2C2C2C),
                                ),
                                textAlign: TextAlign.right,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            if(interface.gateway != null && interface.gateway != '')
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 140,
                      child: Text(
                        '网关:',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF9E9E9E),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        interface.gateway,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF2C2C2C),
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ),
                  ],
                ),
              ),
            if(interface.dnsList != null && interface.dnsList.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 140,
                      child: Text(
                        'DNS:',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF9E9E9E),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        // 使内容靠右对齐
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          // 使用 Collection For 遍历列表
                          for (var dns in interface.dnsList!)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Text(
                                dns,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF2C2C2C),
                                ),
                                textAlign: TextAlign.right,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ==================== 设备标签页 ====================
  Widget _buildDevicesTab(List<DeviceGroupEntity> groups) {
    if (groups == null || groups.isEmpty) {
      return const Center(child: Text('暂无设备数据'));
    }

    return RefreshIndicator(
      onRefresh: () => ref.read(networkProvider.notifier).refreshAll(),
      color: const Color(0xFF7B68EE),
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          for (var (index,item) in groups.indexed)
            if(index != groups.length - 1)...[
              _buildDeviceSection('${item.label} (${item.count})', item.type, item.devices),
              const SizedBox(height: 8),
            ]
            else
              _buildDeviceSection('${item.label} (${item.count})', item.type, item.devices),
        ],
      ),
    );
  }

  Widget _buildDeviceSection(String title, String type, List<DeviceEntity> devices) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2C2C2C),
            ),
          ),
        ),
        ...devices.map((device) => _buildDeviceCard(type,device)).toList(),
      ],
    );
  }

  Widget _buildDeviceCard(String type, DeviceEntity device) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 标题行
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  device.name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2C2C2C),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: device.up
                        ? const Color(0xFFE8F5E9)
                        : const Color(0xFFFFEBEE),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    device.up ? 'UP' : 'DOWN',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: device.up
                          ? const Color(0xFF4CAF50)
                          : const Color(0xFFF44336),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 100,
                    child: Text(
                      'MAC:',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF9E9E9E),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      device.macaddr,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF2C2C2C),
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ],
              ),
            ),
            if(type == 'bridge' && device.ports != null && device.ports.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 100,
                      child: Text(
                        '桥接端口:',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF9E9E9E),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        device.ports.join(', '),
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF2C2C2C),
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ),
                  ],
                ),
              ),
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 100,
                    child: Text(
                      'MTU:',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF9E9E9E),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      device.mtu.toString(),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF2C2C2C),
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 100,
                    child: Text(
                      '接收:',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF9E9E9E),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      '${Tools.formatBytes(device.rxBytes)} (${Tools.formatBytes(device.rxPackets)} Pkts..)',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF2C2C2C),
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 100,
                    child: Text(
                      '发送:',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF9E9E9E),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      '${Tools.formatBytes(device.txBytes)} (${Tools.formatBytes(device.txPackets)} Pkts..)',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF2C2C2C),
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== 无线标签页 ====================
  Widget _buildWirelessTab(List<WirelessRadioEntity> radios) {
    if (radios == null || radios.isEmpty) {
      return const Center(child: Text('暂无无线数据'));
    }

    return RefreshIndicator(
      onRefresh: () => ref.read(networkProvider.notifier).refreshWirelessDevicesOnly(),
      color: const Color(0xFF7B68EE),
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: radios.length,
        itemBuilder: (context, index) {
          final radio = radios[index];
          return _buildRadioCard(radio);
        },
      ),
    );
  }

  Widget _buildRadioCard(WirelessRadioEntity radio) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Radio 标题
            Text(
              radio.name,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2C2C2C),
              ),
            ),
            const SizedBox(height: 8),
            _buildInfoRow('芯片', radio.chip),
            _buildInfoRow('频段', radio.band),
            _buildInfoRow('频宽', radio.width),
            _buildInfoRow('信道', radio.channel.toString()),
            _buildInfoRow('协议', radio.protocols),
            const SizedBox(height: 16),
            // SSID 列表
            ...radio.interfaces.map((iface) => _buildSSIDCard(iface)).toList(),
          ],
        ),
      ),
    );
  }


  Widget _buildInfoRow(String label, String value, {bool isSmall = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: isSmall ? 13 : 14, color: const Color(0xFF9E9E9E))),
          Text(value, style: TextStyle(fontSize: isSmall ? 13 : 14,  color: Color(0xFF2C2C2C), fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }


  Widget _buildSSIDCard(WirelessRadioInterfaceEntity iface) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFE0E0E0),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // SSID 标题行
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Text(
                    'SSID: ',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2C2C2C),
                    ),
                  ),
                  Text(
                    iface.ssid,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2C2C2C),
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8E4F3),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  iface.mode,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF7B68EE),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // SSID 详细信息
          _buildInfoRow('BSSID', iface.bssid, isSmall: true),
          _buildInfoRow('信号', iface.signal, isSmall: true),
          _buildInfoRow('速率', iface.bitrate, isSmall: true),
          _buildInfoRow('加密', iface.encryption, isSmall: true),
        ],
      ),
    );
  }
}
