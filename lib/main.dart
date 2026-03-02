import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // 1. 导入 Riverpod
import 'core/constants/route_constants.dart';

void main() async{
  // 1. 确保 Flutter 引擎与原生层完成绑定
  // 这是在异步 main 中调用插件（如 SharedPreferences）的前提
  WidgetsFlutterBinding.ensureInitialized();

  // 2. 启动 App
  runApp(
      // 使用 ProviderScope 包裹整个应用
      // 它是 Riverpod 存储所有 Provider 状态的地方
      // ProviderScope 必须放在 runApp 的最顶层。它负责管理所有 Provider 的生命周期。
      const ProviderScope(
          child: OPAssistantApp()
      ),
  );
}

class OPAssistantApp extends StatelessWidget {
  const OPAssistantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'OPAssistant',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        routes: RouteConstants.routes,
      );
  }
}
