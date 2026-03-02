import 'package:fpdart/fpdart.dart';

import '../../../core/error/failures.dart';
import '../../entities/core/network_interface_entity.dart';
import '../../entities/core/system_info_entity.dart';

/// OpenWrt 仓库接口（领域层）
/// 定义了与 OpenWrt 路由器交互的所有操作
abstract class OpenWrtRepository {
  /// 登录
  Future<Either<Failure, Map<String,dynamic>>> login();
  
  /// 登出
  Future<Either<Failure, void>> logout();
  
  /// 获取系统信息
  Future<Either<Failure, SystemInfoEntity>> getSystemInfo();
  
  /// 获取网络接口列表
  Future<Either<Failure, List<dynamic>>> getNetworkInterfaces();
  
  /// 获取流量统计
  Future<Either<Failure, Map<String, dynamic>>> getTraffic();
  
  /// 获取服务列表
  Future<Either<Failure, Map<String, dynamic>>> getServices();
  
  /// 重启设备
  Future<Either<Failure, void>> rebootDevice();
  
  /// 执行命令
  Future<Either<Failure, Map<String, dynamic>>> executeCommand(
    String command,
    List<String> params,
  );

  Future<Either<Failure, void>> resetDevice();

  Either<Failure, List<String>> getCurrentSessionPlugins();
}
