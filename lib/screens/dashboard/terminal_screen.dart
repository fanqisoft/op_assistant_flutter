import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:op_assistant/providers/notifier/terminal_notifier.dart';
import '../../domain/entities/terminal/wireless_device_entity.dart';

// 终端页面
class TerminalScreen extends ConsumerStatefulWidget {
  const TerminalScreen({super.key});

  @override
  ConsumerState<TerminalScreen> createState() => _TerminalScreenState();
}

class _TerminalScreenState extends ConsumerState<TerminalScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // 统一的背景装饰
  BoxDecoration _bgDecoration() {
    return const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF8B9FE8),
          Color(0xFFB8A4E8),
        ],
      ),
    );
  }

  // 抽离 TabBar 构造，减少 build 方法嵌套
  Widget _buildTabBar(TabController controller) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: TabBar(
        controller: controller,
        // 取消点击时的水波纹颜色以提升视觉高级感
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        indicator: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        labelColor: const Color(0xFF6B7BA8),
        unselectedLabelColor: const Color(0xFF9BA8C8),
        labelStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        tabs: const [
          Tab(text: '无线终端'),
          Tab(text: 'DHCPv4分配'),
          Tab(text: 'DHCPv6分配'),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // 仅监听 loading 状态用于展示大屏加载动画
    final asyncTerminal = ref.watch(terminalProvider);

    return asyncTerminal.when(
      loading: () => const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF7B68EE)),
        )),
      error: (err, stack) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            Text('错误: $err'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // 根据当前 Tab 决定刷新粒度
                if (_tabController.index == 0) {
                  ref.read(terminalProvider.notifier).refreshAll();
                } else {
                  ref.read(terminalProvider.notifier).refreshDhcpOnly();
                }
              },
              child: const Text('重试'),
            ),
          ],
        ),
      ),
      data: (_) =>
          DefaultTabController(
            length: 3,
            child: Column(
              children: [
                Container(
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
                    labelStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    unselectedLabelStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.normal,
                    ),
                    tabs: [
                      Tab(text: '无线终端'),
                      Tab(text: 'DHCPv4分配'),
                      Tab(text: 'DHCPv6分配'),
                    ],
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      const WirelessTab(), // 独立的子组件
                      const DhcpV4Tab(),
                      const DhcpV6Tab(),
                    ],
                  ),
                ),
              ],
            ),
          )
    );
  }
}

class WirelessTab extends ConsumerWidget {
  const WirelessTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 仅监听无线设备列表
    final devices = ref.watch(wirelessDevicesProvider).value ?? [];

    if (devices == null || devices.length == 0) {
      return Center(
        child: Container(
          margin: EdgeInsets.all(16),
          padding: EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            '暂无终端数据',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF9BA8C8),
            ),
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => ref.read(terminalProvider.notifier).refreshAll(),
      color: const Color(0xFF7B68EE),
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: devices.length,
        itemBuilder: (context, index) {
          final device = devices[index];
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
                        device.hostname,
                        style: const TextStyle(
                          fontSize: 16,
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
                        child: GestureDetector(
                          onTap: () => _kickClient(context, device, ref), // 3. 绑定点击事件
                          behavior: HitTestBehavior.opaque, // 扩大点击热区
                          child: Icon(
                            Icons.delete_outline,
                            size: 20,
                            color: Color(0xFF9BA8C8),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // MAC地址
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 140,
                          child: Text(
                            'MAC地址:',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF9E9E9E),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            device.mac,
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
                  const SizedBox(height: 8),
                  // 信号强度
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 140,
                          child: Text(
                            '信号强度:',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF9E9E9E),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            device.signal,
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
                  const SizedBox(height: 8),
                  // 连接时间
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 140,
                          child: Text(
                            '连接时间:',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF9E9E9E),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            device.connectedTime,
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
                  const SizedBox(height: 8),
                  // 接收速率
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 140,
                          child: Text(
                            '接收速率:',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF9E9E9E),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            device.rxRate,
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
                  const SizedBox(height: 8),
                  // 发送速率
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 140,
                          child: Text(
                            '发送速率:',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF9E9E9E),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            device.txRate,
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
                  const SizedBox(height: 8),
                  // 接口
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 140,
                          child: Text(
                            '接口:',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF9E9E9E),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            '${device.interface}(${device.band})',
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
        },
      ),
    );

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16),
      itemCount: devices.length,
      itemBuilder: (context, index) {
        final device = devices[index];
        return Container(
          margin: EdgeInsets.only(bottom: 16),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              _buildDeviceRow('主机名：', device.hostname, showDelete: true, onDelete:() => _kickClient(context, device, ref)),
              SizedBox(height: 8),
              _buildDeviceRow('MAC地址：', device.mac,),
              SizedBox(height: 8),
              _buildDeviceRow('信号强度：', device.signal),
              SizedBox(height: 8),
              _buildDeviceRow('连接时间：', device.connectedTime),
              SizedBox(height: 8),
              _buildDeviceRow('接收速率：', device.rxRate),
              SizedBox(height: 8),
              _buildDeviceRow('发送速率：', device.txRate),
              SizedBox(height: 8),
              _buildDeviceRow('接口：', '${device.interface}(${device.band})'),
            ],
          ),
        );
      },
    );
  }
}

class DhcpV4Tab extends ConsumerWidget {
  const DhcpV4Tab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 仅监听 DHCPv4 列表
    final leases = ref.watch(dhcpV4LeasesProvider).value ?? [];

    if (leases.isEmpty){
      return Center(
        child: Container(
          margin: EdgeInsets.all(16),
          padding: EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            '暂无DHCPv4分配',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF9BA8C8),
            ),
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => ref.read(terminalProvider.notifier).refreshDhcpOnly(),
      color: const Color(0xFF7B68EE),
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: leases.length,
        itemBuilder: (context, index) {
          final lease = leases[index];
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
                  // MAC地址
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 140,
                          child: Text(
                            '主机名:',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF9E9E9E),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            lease.hostname,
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
                  const SizedBox(height: 8),
                  // 信号强度
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 140,
                          child: Text(
                            'MAC地址:',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF9E9E9E),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            lease.mac,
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
                  const SizedBox(height: 8),
                  // 连接时间
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 140,
                          child: Text(
                            'IP地址:',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF9E9E9E),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            lease.ip,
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
                  const SizedBox(height: 8),
                  // 接收速率
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 140,
                          child: Text(
                            '租约时间:',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF9E9E9E),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            lease.leaseTime,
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
        },
      ),
    );

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16),
      itemCount: leases.length,
      itemBuilder: (context, index) {
        final lease = leases[index];
        return Container(
          margin: EdgeInsets.only(bottom: 16),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              _buildDeviceRow('主机名：', lease.hostname),
              SizedBox(height: 8),
              _buildDeviceRow('MAC地址：', lease.mac),
              SizedBox(height: 8),
              _buildDeviceRow('IP地址：', lease.ip),
              SizedBox(height: 8),
              _buildDeviceRow('租约时间：', lease.leaseTime),
            ],
          ),
        );
      },
    );
  }
}

class DhcpV6Tab extends ConsumerWidget {
  const DhcpV6Tab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 仅监听 DHCPv6 列表
    final leases = ref.watch(dhcpV6LeasesProvider).value ?? [];

    if (leases.isEmpty){
      return Center(
        child: Container(
          margin: EdgeInsets.all(16),
          padding: EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            '暂无DHCPv6分配',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF9BA8C8),
            ),
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => ref.read(terminalProvider.notifier).refreshDhcpOnly(),
      color: const Color(0xFF7B68EE),
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: leases.length,
        itemBuilder: (context, index) {
          final lease = leases[index];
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
                  // MAC地址
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 140,
                          child: Text(
                            '主机名:',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF9E9E9E),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            lease.hostname,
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
                  const SizedBox(height: 8),
                  // 信号强度
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 140,
                          child: Text(
                            'MAC地址:',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF9E9E9E),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            lease.mac,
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
                  const SizedBox(height: 8),
                  // 连接时间
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 140,
                          child: Text(
                            'IP地址:',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF9E9E9E),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            lease.ip,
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
                  const SizedBox(height: 8),
                  // 接收速率
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 140,
                          child: Text(
                            '租约时间:',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF9E9E9E),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            lease.leaseTime,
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
        },
      ),
    );

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16),
      itemCount: leases.length,
      itemBuilder: (context, index) {
        final lease = leases[index];
        return Container(
          margin: EdgeInsets.only(bottom: 16),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              _buildDeviceRow('主机名：', lease.hostname),
              SizedBox(height: 8),
              _buildDeviceRow('MAC地址：', lease.mac),
              SizedBox(height: 8),
              _buildDeviceRow('IP地址：', lease.ip),
              SizedBox(height: 8),
              _buildDeviceRow('租约时间：', lease.leaseTime),
            ],
          ),
        );
      },
    );
  }
}


// 构建设备信息行
Widget _buildDeviceRow(String label, String value, {bool showDelete = false,VoidCallback? onDelete,}) {
  return Row(
    children: [
      Text(
        label,
        style: TextStyle(
          fontSize: 14,
          color: Color(0xFF6B7BA8),
        ),
      ),
      Expanded(
        child: Text(
          value,
          textAlign: TextAlign.right,
          style: TextStyle(
            fontSize: 14,
            color: Color(0xFF2D3748),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      if (showDelete) ...[
        const SizedBox(width: 8),
        GestureDetector(
          onTap: onDelete, // 3. 绑定点击事件
          behavior: HitTestBehavior.opaque, // 扩大点击热区
          child: Icon(
            Icons.delete_outline,
            size: 20,
            color: Color(0xFF9BA8C8),
          ),
        ),
      ],
    ],
  );
}

Future<void> _kickClient(BuildContext context, WirelessDeviceEntity device,WidgetRef ref) async {
  final bool? result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("提示"),
      content: Text('确定要断开 ${device.hostname} 这台设备吗？'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text("确定"),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text("取消"),
        ),

      ],
    ),
  );

  if (result == true) {
    await ref.read(terminalProvider.notifier).kick(device);

    // 2. 弹出移除成功提示
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 8),
            Text("设备已成功移除"),
          ],
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating, // 悬浮样式
        duration: Duration(seconds: 2),      // 2秒后自动消失
      ),
    );
  }
}

