import 'dart:async';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/statistics/network_interface_entity.dart';
import '../../providers/notifier/statistics_notifier.dart';
import '../../providers/state/statistics/bandwidth_state.dart';
import '../../utils/tools.dart';

class StatisticsScreen extends ConsumerStatefulWidget {
  const StatisticsScreen({super.key});

  @override
  ConsumerState<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends ConsumerState<StatisticsScreen> with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    ref.read(appLifecycleStateProvider.notifier).state = state;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 移除原来的 Container 渐变背景，改为与 NetworkScreen 一致的浅灰色
      backgroundColor: const Color(0xFFF5F5F7),
      body: SafeArea( // 建议添加 SafeArea 防止刘海屏遮挡
        child: Column(
          children: [
            _buildTopTabBar(),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: const [
                  BandwidthTab(),
                  LoadTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );

  }

  Widget _buildTopTabBar() {
    // 顶部的 Tab 切换栏
    return Container(
      margin: const EdgeInsets.all(16), // 统一外边距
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
      child: TabBar(
        controller: _tabController,
        labelColor: const Color(0xFF7B68EE), // 统一紫色主调
        unselectedLabelColor: const Color(0xFF9E9E9E),
        indicatorColor: const Color(0xFF7B68EE),
        indicatorWeight: 3,
        indicatorSize: TabBarIndicatorSize.label, // 让下划线与文字等宽
        labelStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        unselectedLabelStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
        tabs: const [
          Tab(text: '带宽'),
          Tab(text: '负载'),
        ],
      ),
    );
  }
}

class BandwidthTab extends ConsumerWidget{
  const BandwidthTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final interfaces = ref.watch(networkInterfacesProvider);
    final stats = ref.watch(bandwidthNotifierProvider);
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        // 1. 网卡选择器 (仅当列表改变时刷新)
        interfaces.when(
          data: (list) => _InterfaceSelector(list: list),
          error: (e, _) => Text('Error: $e'),
          loading: () => const SizedBox(height: 100, child: Center(child: CircularProgressIndicator())),
        ),
        const SizedBox(height: 12),
        stats.when(
            data: (data) => _BandwidthContent(data: data),
            error: (e, _) => const Center(child: Text('获取数据失败')),
            loading: () =>  const Center(child: CircularProgressIndicator())  // 加载中状态
        ),
      ],
    );
  }
}

class _BandwidthContent extends StatelessWidget {
  final BandwidthState data;
  const _BandwidthContent({required this.data});

  @override
  Widget build(BuildContext context) {
    // 如果没有任何数据点，不渲染图表，避免报错
    if (data.rxSpots.isEmpty && data.txSpots.isEmpty) {
      return const SizedBox(
        height: 250,
        child: Center(child: CircularProgressIndicator()),
      );
    }
    return Container(
      margin: const EdgeInsets.only(bottom: 16), // 与 NetworkScreen 间距一致
      decoration: _cardDecoration(),
      child: Padding(
        padding: const EdgeInsets.all(20), // 增加内边距
        child: Column(
          children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Text('入站', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        _buildStatRow('当前:', '${data.currentRxRate}'),
                        _buildStatRow('平均:', '${data.avgRxRate}'),
                        _buildStatRow('峰值:', '${data.peakRxRate}'),
                      ],
                    ),
                  ),
                  Container(width: 1, height: 60, color: Colors.grey.shade300),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Text('出站', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        _buildStatRow('当前:', '${data.currentTxRate}'),
                        _buildStatRow('平均:', '${data.avgTxRate}'),
                        _buildStatRow('峰值:', '${data.peakTxRate}'),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: const BoxDecoration(
                      color: Colors.cyan,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Text('入站', style: TextStyle(fontSize: 12)),
                  const SizedBox(width: 16),
                  Container(
                    width: 12,
                    height: 12,
                    decoration: const BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Text('出站', style: TextStyle(fontSize: 12)),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                  height: 250,
                  child: LineChart(_buildChartData())
              )
          ],
        ),
      ),
    );
  }


  Widget _buildValue(String label, String val) => Column(
    children: [
      Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      Text(val, style: const TextStyle(color: Colors.blue)),
    ],
  );


  LineChartData _buildChartData() {
  return LineChartData(
    gridData: FlGridData(
      show: true,
      drawVerticalLine: false,
      getDrawingHorizontalLine: (value) {
        return FlLine(
          color: Colors.grey.shade300,
          strokeWidth: 1,
        );
      },
    ),
    titlesData: FlTitlesData(
      leftTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: 60,
          getTitlesWidget: (value, meta) {
            return Text(
              '${Tools.formatBandwidth(value.toInt())}',
              style: const TextStyle(fontSize: 9, color: Colors.grey),
            );
          },
        ),
      ),
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: 22,
          // 每隔 3 个点显示一个时间标签，避免拥挤
          interval: 3,
          getTitlesWidget: (value, meta) {
            // Show time labels
            final now = DateTime.now();
            final secondsAgo = (data.timeCounter - value) * 3;
            final time = now.subtract(Duration(seconds: secondsAgo.toInt()));
            return Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                '${time.minute}:${time.second.toString().padLeft(2, '0')}',
                //'${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}',
                style: const TextStyle(fontSize: 9, color: Colors.grey),
              ),
            );
          },
        ),
      ),
      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
    ),
    borderData: FlBorderData(show: false),
    // 图表坐标轴、线条颜色、数据来源等配置
    lineBarsData: [
      LineChartBarData( // 入站线
          spots: data.rxSpots,
          curveSmoothness: 0.3,
          barWidth: 2,
          color: Colors.cyan,
          isCurved: true, // 曲线平滑
          dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(
            show: true,
            color: Colors.cyan.withOpacity(0.1),
          ),
      ), // 隐藏点，图表更干净
      LineChartBarData(
          spots: data.txSpots,
          curveSmoothness: 0.3,
          barWidth: 2,
          color: Colors.green,
          isCurved: true, // 曲线平滑
          dotData: const FlDotData(show: false), // 隐藏点，图表更干净
          belowBarData: BarAreaData(
            show: true,
            color: Colors.green.withOpacity(0.1),
          ),
      ),
    ],
  );
}
}

class _InterfaceSelector extends ConsumerWidget{
  final List<NetworkInterfaceEntity> list;

  const _InterfaceSelector({required this.list});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedInterfaceProvider);
    return         // 1. 网卡选择器 (横向排列的标签)
      Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('选择接口:', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: list.map((iface) {
                  final isSelected = iface.name == selected;
                  return GestureDetector(
                    onTap: () => ref.read(selectedInterfaceProvider.notifier).state = iface.name,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        // 选中时使用主紫色，未选中时使用浅灰色
                        color: isSelected ? const Color(0xFF7B68EE) : const Color(0xFFE8E4F3),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        iface.name,
                        style: TextStyle(
                          color: isSelected ? Colors.white : const Color(0xFF7B68EE),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      );
  }
}

// --- 负载 Tab 组件 ---
class LoadTab extends ConsumerWidget {

  const LoadTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loadStats = ref.watch(loadNotifierProvider);

    return loadStats.when(
      data: (data) => ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const Text('当前负载', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            _buildStatRow('1分钟:', data.current1m.toStringAsFixed(2)),
                            _buildStatRow('5分钟:', data.current5m.toStringAsFixed(2)),
                            _buildStatRow('15分钟:', data.current15m.toStringAsFixed(2)),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const Text('平均', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            _buildStatRow('1分钟:', data.avg1m.toStringAsFixed(2)),
                            _buildStatRow('5分钟:', data.avg5m.toStringAsFixed(2)),
                            _buildStatRow('15分钟:', data.avg15m.toStringAsFixed(2)),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const Text('峰值', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            _buildStatRow('1分钟:', data.peak1m.toStringAsFixed(2)),
                            _buildStatRow('5分钟:', data.peak5m.toStringAsFixed(2)),
                            _buildStatRow('15分钟:', data.peak15m.toStringAsFixed(2)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildLegendItem(Colors.pink.shade200, '1分钟'),
                      const SizedBox(width: 12),
                      _buildLegendItem(Colors.cyan.shade200, '5分钟'),
                      const SizedBox(width: 12),
                      _buildLegendItem(Colors.orange.shade200, '15分钟'),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 250,
                    child: LineChart(LineChartData(
                      backgroundColor: Colors.white,
                      gridData: FlGridData(
                        show: true,
                        drawVerticalLine: false,
                        getDrawingHorizontalLine: (value) {
                          return FlLine(
                            color: Colors.grey.withOpacity(0.1),
                            strokeWidth: 1,
                          );
                        },
                      ),
                      titlesData: FlTitlesData(
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 35,
                            getTitlesWidget: (value, meta) {
                              return Text(
                                value.toStringAsFixed(2),
                                style: const TextStyle(fontSize: 9, color: Colors.grey),
                              );
                            },
                          ),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 22,
                            getTitlesWidget: (value, meta) {
                              final now = DateTime.now();
                              final secondsAgo = (data.timeCounter - value) * 3;
                              final time = now.subtract(Duration(seconds: secondsAgo.toInt()));
                              return Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}',
                                  style: const TextStyle(fontSize: 9, color: Colors.grey),
                                ),
                              );
                            },
                          ),
                        ),
                        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      ),
                      borderData: FlBorderData(show: false),
                      // 图表坐标轴、线条颜色、数据来源等配置
                      lineBarsData: [
                        LineChartBarData(
                            spots: data.load1mSpots,
                            isCurved: true,
                            color: Colors.pink.shade300,
                            barWidth: 2,
                            dotData: FlDotData(
                              show: true,
                              getDotPainter: (spot, percent, barData, index) {
                                return FlDotCirclePainter(
                                  radius: 3,
                                  color: Colors.pink.shade400,
                                  strokeWidth: 0,
                                );
                              },
                            ),
                            belowBarData: BarAreaData(
                              show: true,
                              color: Colors.pink.shade100.withValues(alpha: 0.1),
                            ),
                        ),
                        LineChartBarData(
                            spots: data.load5mSpots,
                            isCurved: true,
                            color: Colors.cyan.shade300,
                            barWidth: 2,
                            dotData: FlDotData(
                              show: true,
                              getDotPainter: (spot, percent, barData, index) {
                                return FlDotCirclePainter(
                                  radius: 3,
                                  color: Colors.cyan.shade400,
                                  strokeWidth: 0,
                                );
                              },
                            ),
                            belowBarData: BarAreaData(
                              show: true,
                              color: Colors.cyan.shade100.withValues(alpha: 0.1),
                            ),
                        ),
                        LineChartBarData(
                            spots: data.load15mSpots,
                            isCurved: true,
                            color: Colors.orange.shade300,
                            barWidth: 2,
                            dotData: FlDotData(
                              show: true,
                              getDotPainter: (spot, percent, barData, index) {
                                return FlDotCirclePainter(
                                  radius: 3,
                                  color: Colors.orange.shade400,
                                  strokeWidth: 0,
                                );
                              },
                            ),
                            belowBarData: BarAreaData(
                              show: true,
                              color: Colors.orange.shade100.withValues(alpha: 0.1),
                            ),
                        ),
                      ],
                    )),
                  )
                ],
              ),
            ),
          )
        ],
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => const Center(child: Text('加载失败')),
    );
  }

  Widget _buildLegendItem(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(color: color.withValues(alpha: 0.5), width: 2),
          ),
        ),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

// 这里的辅助函数用于构建那些重复的小行文字（如 “当前: 0 KB/s”）
Widget _buildStatRow(String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.black87)),
        const SizedBox(width: 8),
        Text(value, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
      ],
    ),
  );
}

BoxDecoration _cardDecoration() {
  return BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.05),
        blurRadius: 10,
        offset: const Offset(0, 2),
      ),
    ],
  );
}


