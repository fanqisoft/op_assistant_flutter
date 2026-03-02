import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:op_assistant/domain/entities/application/plugin/nikki_subscription_entity.dart';
import '../../../domain/entities/application/plugin/nikki_subscription_state.dart';
import '../../../providers/notifier/nikki_notifier.dart';


class NikkiScreen extends ConsumerWidget {
  const NikkiScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 1. 监听三个不同的异步状态
    final versionAsync = ref.watch(nikkiVersionDataProvider);
    final execStatusAsync = ref.watch(nikkiExecStatusProvider);
    final subscriptionAsync = ref.watch(nikkiSubscriptionProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Nikki 控制台'), centerTitle: true),
      body: RefreshIndicator(
        onRefresh: () async {
          // 同时刷新多个 provider
          await ref.read(nikkiExecStatusProvider.notifier).refreshAll();
          await ref.read(nikkiSubscriptionProvider.notifier).refreshAll();
          ref.invalidate(nikkiVersionDataProvider);
        },
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            // --- 运行状态部分 ---
            execStatusAsync.when(
              data: (status) => Card(
                child: SwitchListTile(
                  title: const Text('服务运行状态'),
                  subtitle: Text(status.running ? '正在运行' : '已停止'),
                  value: status.running,
                  onChanged: (v) => ref.read(nikkiExecStatusProvider.notifier).toggleRunning(v),
                ),
              ),
              loading: () => const Center(child: LinearProgressIndicator()),
              error: (err, _) => Card(child: ListTile(title: Text('状态获取失败: $err'))),
            ),

            const SizedBox(height: 20),

            // --- 配置文件选择部分 ---
            const Padding(
              padding: EdgeInsets.only(left: 4, bottom: 8),
              child: Text("配置文件", style: TextStyle(fontWeight: FontWeight.bold)),
            ),

            subscriptionAsync.when(
              data: (subState) => _buildSubscriptionCard(context, ref, subState),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => Text("加载订阅失败: $err"),
            ),

            const SizedBox(height: 24),

            // --- 版本信息部分 ---
            versionAsync.when(
              data: (version) => Card(
                child: Column(
                  children: [
                    ListTile(title: const Text('插件版本'), trailing: Text(version.app)),
                    const Divider(height: 1),
                    ListTile(title: const Text('核心版本'), trailing: Text(version.core)),
                  ],
                ),
              ),
              loading: () => const SizedBox.shrink(), // 或者显示骨架屏
              error: (_, __) => const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

  // 构建订阅选择区域
  Widget _buildSubscriptionCard(BuildContext context, WidgetRef ref,  NikkiSubscriptionState  subState) {
    final bool isAlreadyActive = subState.selectedSubscriptionName == subState.currentSubscriptionName;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          DropdownButtonFormField<String>(
            value: subState.selectedSubscriptionName,
            isExpanded: true,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
            ),
            items: subState.subscriptions.map((NikkiSubscriptionEntity subscription) {
              bool isActive = (subscription.filename == subState.currentSubscriptionName);
              return DropdownMenuItem(
                value: subscription.filename,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(subscription.subscription_name),
                    if (isActive)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: Colors.blue, width: 0.5),
                        ),
                        child: const Text(
                          "生效中",
                          style: TextStyle(color: Colors.blue, fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                      ),
                  ],
                ),
              );
            }).toList(),
            onChanged: (val) {
              if (val != null) {
                ref.read(nikkiSubscriptionProvider.notifier).selectConfig(val);
              }
            },
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 45,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.check_circle_outline),
              // --- 核心修改点 2: 根据状态切换文字 ---
              label: Text(isAlreadyActive ? "当前已是最新配置" : "应用当前选择"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                // --- 核心修改点 3: 禁用时的颜色（可选，Flutter会有默认灰色） ---
                disabledBackgroundColor: Colors.grey.withOpacity(0.3),
                disabledForegroundColor: Colors.grey,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              // --- 核心修改点 4: 如果已生效，onPressed 传 null 则按钮自动置灰 ---
              onPressed: isAlreadyActive
                  ? null
                  : () => _handleApply(context, ref),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleApply(BuildContext context, WidgetRef ref) async {
    // 显示加载 Loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      await ref.read(nikkiSubscriptionProvider.notifier).applyConfig();
      if (context.mounted) {
        Navigator.pop(context); // 关闭 Loading
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('配置应用成功')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('应用失败: $e')),
        );
      }
    }
  }
}