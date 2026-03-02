import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:op_assistant/domain/entities/application/startup_table_entity.dart';
import 'package:op_assistant/providers/notifier/application_notifier.dart';

class StartupItemsScreen extends ConsumerWidget {
  const StartupItemsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var notifier = ref.watch(startupTableNotifierProvider);
    return Scaffold(
      backgroundColor: const Color(0xFFEEEEF8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black87, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          '启动项',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        color: const Color(0xFF7B68EE), // 刷新进度条的颜色
        onRefresh: () async {
          // 调用 provider 的刷新方法
          await ref.read(startupTableNotifierProvider.notifier).refreshAll();
        },
        child: notifier.when(
          data: (state) {
            var datas = state.datas;
            if (datas != null && datas.isNotEmpty) {
              return Container(
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // 表头
                    _buildHeader(),
                    const Divider(height: 1, thickness: 1, color: Color(0xFFF0F0F0)),
                    // 列表
                    Expanded(
                      child: ListView.separated(
                        padding: EdgeInsets.zero,
                        itemCount: datas.length,
                        separatorBuilder: (_, __) =>
                        const Divider(height: 1, thickness: 1, color: Color(0xFFF0F0F0)),
                        itemBuilder: (context, index) =>
                            _buildRow(datas[index], index),
                      ),
                    ),
                  ],
                ),
              );
            } else {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  SizedBox(height: MediaQuery.of(context).size.height * 0.3),
                  Center(
                    child: Container(
                      margin: const EdgeInsets.all(16),
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Text(
                        '暂无数据',
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF9BA8C8),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }
          },
          error: (err, stack) => ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              SizedBox(height: MediaQuery.of(context).size.height * 0.3),
              Center(
                child: Column(
                  children: [
                    const Icon(Icons.error_outline, size: 48, color: Colors.red),
                    const SizedBox(height: 16),
                    Text('错误: $err'),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => ref.read(startupTableNotifierProvider.notifier).refreshAll(),
                      child: const Text('重试'),
                    ),
                  ],
                ),
              ),
            ],
          ),
          loading: () => const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF7B68EE)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      color: const Color(0xFFF5F6FF),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      child: Row(
        children: [
          // 服务名称
          const Expanded(
            flex: 5,
            child: Text(
              '服务名称',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          _headerCell('优先级', flex: 3),
          _headerCell('启用',   flex: 2),
          _headerCell('运行',   flex: 2),
        ],
      ),
    );
  }

  Widget _headerCell(String text, {required int flex}) {
    return Expanded(
      flex: flex,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildRow(StartupTableEntity item, int index) {
    return Container(
      color: index.isEven ? Colors.white : const Color(0xFFFAFAFF),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          // 服务名
          Expanded(
            flex: 5,
            child: Text(
              item.key,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
          ),
          // 优先级
          Expanded(
            flex: 3,
            child: Text(
              '${item.start}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black54,
              ),
            ),
          ),
          // 启用标签
          Expanded(
            flex: 2,
            child: Center(
              child: _StatusBadge(
                label: item.enabled ? '是' : '否',
                bgColor: item.enabled
                    ? const Color(0xFFE6F9EF)
                    : const Color(0xFFFFECEC),
                textColor: item.enabled
                    ? const Color(0xFF27AE60)
                    : const Color(0xFFE74C3C),
              ),
            ),
          ),
          // 运行状态标签
          Expanded(
            flex: 2,
            child: Center(
              child: _StatusBadge(
                label: item.running ? '运行' : '停止',
                bgColor: item.running
                    ? const Color(0xFFE6F9EF)
                    : const Color(0xFFFFECEC),
                textColor: item.running
                    ? const Color(0xFF27AE60)
                    : const Color(0xFFE74C3C),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String label;
  final Color bgColor;
  final Color textColor;

  const _StatusBadge({
    required this.label,
    required this.bgColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }
}
