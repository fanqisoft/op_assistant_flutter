import 'package:flutter/material.dart';

import '../../domain/entities/application/application_item_entity.dart';

/// 应用程序常量
class AppConstants {
  // 应用信息
  static const String appName = 'OPAssistant';
  static const String appVersion = '1.0.0';
  
  // 存储键
  static const String storageKeyDevices = 'saved_devices';
  static const String storageKeySelectedDevice = 'selected_device';
  static const String storageKeySelectedSessionId = 'selected_device_id';
  static const String storageKeyLanguage = 'language';
  static const String storageKeyTheme = 'theme';
  
  // 路由名称
  static const String routeHome = '/';
  static const String routeAddDevice = '/add_device';
  static const String routeDashboard = '/dashboard';
  static const String routeHelp = '/help';
  static const String routeLanguage = '/language';
  static const String routeAbout = '/about';
  
  // 默认值
  static const int defaultPort = 80;
  static const String defaultProtocol = 'http';
  static const int defaultChartWindowSize = 15; //chart图表默认最多显示最近 15 条数据点

  // 支持的插件列表
  static final Map<String,ApplicationItemEntity> supportedPlugins = {
    "luci-app-nikki": ApplicationItemEntity(label: 'Nikki', icon: Icons.vpn_lock, isVisible: true,routeName: '/nikki'),
  };
}
