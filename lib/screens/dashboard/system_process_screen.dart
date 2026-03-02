import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:op_assistant/domain/entities/application/process_table_entity.dart';

import '../../providers/notifier/application_notifier.dart';

class SystemProcessScreen extends ConsumerStatefulWidget {
  const SystemProcessScreen({super.key});

  @override
  ConsumerState<SystemProcessScreen> createState() => _SystemProcessScreenState();
}

class _SystemProcessScreenState extends ConsumerState<SystemProcessScreen> {
  // 1. 定义控制器
  late ExpansionTileController _controller = ExpansionTileController();

  @override
  void initState() {
    super.initState();
    _controller = ExpansionTileController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var notifier = ref.watch(processNotifierProvider);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black54, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          '系统进程',
          style: TextStyle(color: Colors.black87, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: Colors.blueAccent.withOpacity(0.2), height: 1),
        ),
      ),
      body: Column(
        children: [
          // 3. 蓝色表头
          _buildHeader(),
          notifier.when(
            data: (state) {
              var datas = state.datas;
              var expandedPids = state.expandedPids;
              if (datas != null && datas.isNotEmpty) {
                // 进程列表
                return Expanded(
                  child: ListView.separated(
                    itemCount: datas.length,
                    separatorBuilder: (context, index) => const Divider(height: 1, thickness: 0.5),
                    itemBuilder: (context, index) => _buildExpandableProcessRow(datas[index], expandedPids),
                  ),
                );
              }
              else{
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
            },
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
                    },
                    child: const Text('重试'),
                  ),
                ],
              ),
            ),
            loading: () => const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF7B68EE)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      color: const Color(0xFFE8EFFF), // 浅蓝色背景
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          const Expanded(flex: 4, child: Text('进程名称', style: _headerStyle)),
          _headerCell('CPU', flex: 2),
          _headerCell('内存', flex: 4),
          _headerCell('状态', flex: 2),
        ],
      ),
    );
  }

  static const _headerStyle = TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black87);

  Widget _headerCell(String text, {required int flex}) {
    return Expanded(
      flex: flex,
      child: Text(text, textAlign: TextAlign.center, style: _headerStyle),
    );
  }

  // 4. 可展开的行
  Widget _buildExpandableProcessRow(ProcessTableEntity process, Map<int,bool> expandedPids) {

    return Theme(
      // 去掉 ExpansionTile 默认的边框和箭头
      data: ThemeData().copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        key: ValueKey(process.pid),
        onExpansionChanged: (isExpanded) => ref.read(processNotifierProvider.notifier).toggleProcessDetail(process.pid,isExpanded),
        initiallyExpanded:expandedPids.containsKey(process.pid),
        //controller: _controller,
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        trailing: const SizedBox.shrink(), // 隐藏右侧箭头
        title: Row(
          children: [
            // 进程名和PID
            Expanded(
              flex: 4,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(process.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Colors.black87)),
                  Text('PID: ${process.pid}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
            // CPU
            Expanded(
              flex: 2,
              child: Text(process.cpuStr, textAlign: TextAlign.center, style: const TextStyle(color: Colors.redAccent, fontSize: 14)),
            ),
            // 内存
            Expanded(
              flex: 4,
              child: Text(process.displayMem, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFF4CAF50), fontSize: 13, fontWeight: FontWeight.w500)),
            ),
            // 状态
            Expanded(
              flex: 2,
              child: Text(process.stat, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFF2196F3), fontWeight: FontWeight.bold)),
            ),
          ],
        ),
        // 5. 展开后的详情部分
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: const Color(0xFFF8F9FB), // 详情页淡灰色背景
            child: Row(
              children: [
                const Spacer(flex: 6), // 左侧留空，对齐图片样式
                Expanded(
                  flex: 6,
                  child: Column(
                    children: [
                      _detailRow('用户：', process.user),
                      _detailRow('父进程ID：', '${process.ppid}'),
                      _detailRow('内存占比：', process.displayMem),
                      _detailRow('命令：', process.command),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 70, child: Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13))),
          Expanded(child: Text(value, style: const TextStyle(color: Colors.black87, fontSize: 13, height: 1.3))),
        ],
      ),
    );
  }
}