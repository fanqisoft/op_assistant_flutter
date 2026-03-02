import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/application/application_item_entity.dart';
import '../../providers/notifier/application_notifier.dart';

class ApplicationsScreen extends ConsumerWidget {
  const ApplicationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 监听插件数据
    //final plugins = ref.watch(pluginProvider.future).then((value) => value.where((p) => p.isVisible).toList());
    final plugins = ref.watch(pluginProvider);

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFB8A9E8), Color(0xFFA8B8E8), Color(0xFFB8C8F0)],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // 1. 系统工具卡片
              Expanded(
                child: _buildSectionCard(
                  title: '系统工具',
                  child: _buildSystemGrid(context),
                ),
              ),
              const SizedBox(height: 16),
              // 2. 插件中心卡片
              plugins.when(
                data: (list) => Expanded(
                            child: _buildSectionCard(
                            title: '插件中心',
                            child: _buildPluginGrid(list),
                  ),
                ),
                error: (e, _) => Text('Error: $e'),
                loading: () => const SizedBox(height: 100, child: Center(child: CircularProgressIndicator())),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 通用的卡片外壳
  Widget _buildSectionCard({required String title, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(child: child),
        ],
      ),
    );
  }

  // 固定写死的系统工具网格
  Widget _buildSystemGrid(BuildContext context) {
    final List<ApplicationItemEntity> systemItems = [
      ApplicationItemEntity(icon: Icons.route_outlined, label: '路由表', routeName: '/route_table'),
      ApplicationItemEntity(icon: Icons.list_alt_outlined, label: '系统进程', routeName: '/system_process'),
      ApplicationItemEntity(icon: Icons.rocket_launch_outlined, label: '启动项', routeName: '/startup_items'),
      ApplicationItemEntity(icon: Icons.refresh, label: '重启', routeName: '/reboot'),
      ApplicationItemEntity(icon: Icons.restore_outlined, label: '复位', routeName: '/factory_reset'),
    ];

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.8,
      ),
      itemCount: systemItems.length,
      itemBuilder: (context, index) => _buildIconButton(
        icon: systemItems[index].icon,
        label: systemItems[index].label,
        onTap: () => Navigator.pushNamed(context, systemItems[index].routeName!),
      ),
    );
  }

  // 动态渲染的插件网格
  Widget _buildPluginGrid(List<ApplicationItemEntity> plugins) {
    if (plugins.isEmpty) {
      return const Center(child: Text('暂无可用插件', style: TextStyle(color: Colors.grey)));
    }
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.8,
      ),
      itemCount: plugins.length,
      itemBuilder: (context, index) => _buildIconButton(
        icon: plugins[index].icon,
        label: plugins[index].label,
        onTap: () => Navigator.pushNamed(context, plugins[index].routeName!),
        isPlugin: true,
      ),
    );
  }

  // 统一的按钮样式
  Widget _buildIconButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isPlugin = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isPlugin
                    ? [const Color(0xFF6DADEB), const Color(0xFF4E92C9)] // 插件用蓝色系区分
                    : [const Color(0xFF6DD5A8), const Color(0xFF4EC98A)],
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: Colors.white, size: 26),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: Colors.black87),
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}