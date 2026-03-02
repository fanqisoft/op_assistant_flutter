import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/notifier/application_notifier.dart';

class RebootScreen extends ConsumerWidget {
  const RebootScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    // 监听重启状态
    final rebootState = ref.watch(rebootNotifierProvider);
    final isLoading = rebootState.isLoading;

    // 监听状态变化以显示 SnackBar 或导航
    ref.listen(rebootNotifierProvider, (previous, next) {
      if (next.hasError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('重启失败: ${next.error}'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      } else if (previous is AsyncLoading && !next.isLoading) {
        // 重启成功
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('重启指令已发送'),
            backgroundColor: Color(0xFF4EC98A),
            behavior: SnackBarBehavior.floating,
          ),
        );
        Navigator.pop(context);
      }
    });

    return Scaffold(
      // 与设计图一致的渐变背景
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFB8A9E8),
              Color(0xFFA8B8EC),
              Color(0xFFB0B8F0),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // AppBar 区域
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios,
                          color: Colors.black87, size: 20),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Expanded(
                      child: Text(
                        '设备重启',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    const SizedBox(width: 48), // 平衡左侧按钮
                  ],
                ),
              ),

              // 主卡片
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 36),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 20,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // 重启图标
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF5F5F5),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFFE0E0E0),
                            width: 1.5,
                          ),
                        ),
                        child: const Icon(
                          Icons.restart_alt_rounded,
                          size: 44,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // 标题
                      const Text(
                        '设备重启',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // 说明
                      const Text(
                        '确定要重启设备吗?',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black45,
                        ),
                      ),
                      const SizedBox(height: 32),

                      // 重启按钮
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: isLoading
                              ? null
                              : () {
                            ref.read(rebootNotifierProvider.notifier).rebootDevice();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFE84040),
                            foregroundColor: Colors.white,
                            disabledBackgroundColor:
                            const Color(0xFFE84040).withOpacity(0.6),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            elevation: 0,
                          ),
                          child: isLoading
                              ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2.5,
                            ),
                          )
                              : const Text(
                            '重启设备',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

