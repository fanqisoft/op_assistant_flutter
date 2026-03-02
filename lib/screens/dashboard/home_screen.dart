import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/main/device info_entity.dart';
import '../../domain/entities/main/disk_info_entity.dart';
import '../../domain/entities/main/network_status_entity.dart';
import '../../domain/entities/main/system_status_entity.dart';
import '../../providers/notifier/overview_notifier.dart';


// 概念页面
class OverviewScreen extends ConsumerWidget {
  const OverviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final overviewAsync = ref.watch(overviewProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      body: overviewAsync.when(
        loading: () => const Center(child: CircularProgressIndicator(color: Color(0xFF7B68EE))),
        error: (err, stack) => Center(child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Error: $err', textAlign: TextAlign.center),
            ElevatedButton(
                onPressed: () => ref.read(overviewProvider.notifier).refresh(),
                child: const Text('重试'))
          ],
        )),
        data: (data) => RefreshIndicator(
          onRefresh: () => ref.read(overviewProvider.notifier).refresh(),
          child: RepaintBoundary(
            child: Container(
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
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  RepaintBoundary(child: _buildDeviceInfoCard(data.deviceInfo, data.systemStatus)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(child: RepaintBoundary(child: _buildCpuCard(data.systemStatus))),
                      const SizedBox(width: 12),
                      Expanded(child: RepaintBoundary(child: _buildStorageCard(data.systemStatus))),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(child: RepaintBoundary(child: _buildMemoryCard(data.systemStatus))),
                      const SizedBox(width: 12),
                      Expanded(child: RepaintBoundary(child: _buildConnectionCard(data.systemStatus))),
                    ],
                  ),
                  const SizedBox(height: 12),
                  RepaintBoundary(child: _buildNetworkStatusCard(data.networkStatus)),
                  const SizedBox(height: 12),
                  RepaintBoundary(child: _buildDiskUsageCard(data.diskInfo)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }


  Widget _buildDeviceInfoCard(DeviceInfoEntity deviceInfo, SystemStatusEntity systemStatus) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.router, color: Colors.deepPurple.shade700, size: 20),
                const SizedBox(width: 8),
                Text(
                  deviceInfo.model,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple.shade700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildInfoRow('', deviceInfo.version, isLabel: true),
            const Divider(height: 20),
            _buildInfoRow('主机名:', systemStatus.hostname),
            _buildInfoRow('架构:', systemStatus.architecture),
            _buildInfoRow('目标平台:', systemStatus.target),
            _buildInfoRow('内核版本:', systemStatus.kernel),
            _buildInfoRow('温度:', systemStatus.temperature),
            _buildInfoRow('本地时间:', systemStatus.localtime),
            _buildInfoRow('运行时间:', systemStatus.uptime),
          ],
        ),
      ),
    );
  }

  Widget _buildCpuCard(SystemStatusEntity systemStatus) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('CPU占用', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                Icon(Icons.memory, color: Colors.deepPurple.shade700, size: 20),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              systemStatus.cpuUsage,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple.shade700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'max: ${systemStatus.cpuLoad}',
              style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStorageCard(SystemStatusEntity systemStatus) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('内存占用', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                Icon(Icons.sd_storage, color: Colors.deepPurple.shade700, size: 20),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              systemStatus.memoryUsage,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple.shade700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              systemStatus.memoryDetail,
              style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMemoryCard(SystemStatusEntity systemStatus) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('内存缓存', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                Icon(Icons.storage, color: Colors.deepPurple.shade700, size: 20),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              systemStatus.memoryCachePercent,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple.shade700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              systemStatus.memoryCacheDetail,
              style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConnectionCard(SystemStatusEntity systemStatus) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('连接数', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                Icon(Icons.link, color: Colors.deepPurple.shade700, size: 20),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              systemStatus.connectionsPercent,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple.shade700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              systemStatus.connectionsDetail,
              style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNetworkStatusCard(NetworkStatusEntity networkStatus) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.network_check, color: Colors.deepPurple.shade700, size: 20),
                const SizedBox(width: 8),
                const Text('网络状态', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 12),
            _buildInfoRow('WAN口IP:', networkStatus.wanIp),
            _buildInfoRow('LAN口IP:', networkStatus.lanIp),
            _buildInfoRow('网关:', networkStatus.gateway),
            _buildInfoRow('DNS:', networkStatus.dns),
          ],
        ),
      ),
    );
  }

  Widget _buildDiskUsageCard(List<DiskInfoEntity> diskInfo) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.storage, color: Colors.deepPurple.shade700, size: 20),
                const SizedBox(width: 8),
                const Text('磁盘使用情况', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 16),
            ...diskInfo.map((disk) => _buildDiskItem(
                disk.mount,
                disk.device,
                int.parse(disk.usagePercent),
                '${disk.usedSize} / ${disk.totalSize}'
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildDiskItem(String name, String path, int percentage, String size) {
    Color barColor = percentage < 50 ? Colors.green : (percentage < 80 ? Colors.orange : Colors.red);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                    Text(path, style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
                  ],
                ),
              ),
              Text('$percentage%', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: percentage / 100,
              backgroundColor: Colors.grey.shade300,
              valueColor: AlwaysStoppedAnimation<Color>(barColor),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 4),
          Text(size, style: TextStyle(fontSize: 10, color: Colors.grey.shade600)),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {bool isLabel = false, bool rightAlign = false}) {
    if (isLabel) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Text(
          value,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: rightAlign ? MainAxisAlignment.end : MainAxisAlignment.spaceBetween,
        children: [
          if (!rightAlign) Text(label, style: const TextStyle(fontSize: 12, color: Colors.black87)),
          Flexible(
            child: Text(
              value,
              style: const TextStyle(fontSize: 12, color: Colors.black54),
              textAlign: rightAlign ? TextAlign.right : TextAlign.right,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
