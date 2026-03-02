import 'package:flutter/cupertino.dart';
import 'package:op_assistant/screens/dashboard/plugin/nikki_screen.dart';

import '../../screens/about_screen.dart';
import '../../screens/add_device_screen.dart';
import '../../screens/dashboard/device_management_screen.dart';
import '../../screens/dashboard/factory_reset_screen.dart';
import '../../screens/dashboard/reboot_screen.dart';
import '../../screens/dashboard/route_table_screen.dart';
import '../../screens/dashboard/startup_items_screen.dart';
import '../../screens/dashboard/system_process_screen.dart';
import '../../screens/device_list_screen.dart';
import '../../screens/help_screen.dart';
import '../../screens/language_screen.dart';


class RouteConstants {
  static final Map<String, WidgetBuilder> routes =  {
    '/': (context) => const DeviceListScreen(),
    '/add_device': (context) => const AddDeviceScreen(),
    '/dashboard': (context) => const DeviceManagementScreen(),
    '/help': (context) => const HelpScreen(),
    '/language': (context) => const LanguageScreen(),
    '/about': (context) => const AboutScreen(),
    '/route_table': (context) => const RouteTableScreen(),
    '/system_process': (context) => const SystemProcessScreen(),
    '/startup_items': (context) => const StartupItemsScreen(),
    '/reboot': (context) => const RebootScreen(),
    '/factory_reset': (context) => const FactoryResetScreen(),
    '/nikki': (context) => const NikkiScreen(),
  };
}


