import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/application/route_table_entity.dart';
import '../../providers/notifier/application_notifier.dart';



class RouteTableScreen extends ConsumerWidget {
  const RouteTableScreen({super.key});

  Color _getTypeColor(String type) {
    switch (type) {
      case '默认路由':
        return const Color(0xFFB8D4FF);
      case '主机路由':
        return const Color(0xFFB8FFD4);
      case '网络路由':
        return const Color(0xFFD4B8FF);
      default:
        return const Color(0xFFE0E0E0);
    }
  }

  Color _getTypeTextColor(String type) {
    switch (type) {
      case '默认路由':
        return const Color(0xFF3A7BD5);
      case '主机路由':
        return const Color(0xFF27AE60);
      case '网络路由':
        return const Color(0xFF8E44AD);
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    var notifier = ref.watch(routeTableNotifierProvider);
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
          '路由表',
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
          await ref.read(routeTableNotifierProvider.notifier).refreshAll();
        },
        child: notifier.when(
          data: (state) {
            var datas = state.datas;
            if (datas != null && datas.isNotEmpty) {
              return ListView.builder(
                // 即使内容不满一屏也允许滚动，这样才能触发下拉刷新
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                itemCount: datas.length,
                itemBuilder: (context, index) {
                  return _buildRouteCard(datas[index], index);
                },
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
                      onPressed: () => ref.read(routeTableNotifierProvider.notifier).refreshAll(),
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

  Widget _buildRouteCard(RouteTableEntity route, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 标题行：编号 + 类型标签
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '#${index + 1}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getTypeColor(route.type),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    route.type,
                    style: TextStyle(
                      fontSize: 12,
                      color: _getTypeTextColor(route.type),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if(route.destination != null && route.destination != '')
              _buildField('目标', route.destination),
            if(route.gateway != null && route.gateway != '')
              _buildField('网关', route.gateway),
            if(route.device != null && route.device != '')
              _buildField('设备', route.device),
            if(route.src != null && route.src != '')
              _buildField('源地址', route.src),
            if(route.scope != null && route.scope != '')
              _buildField('作用域', route.scope),
            if(route.table != null && route.table != '')
              _buildField('表', route.table),
          ],
        ),
      ),
    );
  }

  Widget _buildField(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black54,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
