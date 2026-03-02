import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Text(
              'OPAssistant 菜单',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.list),
            title: const Text('设备列表'),
            onTap: () {
              Navigator.pop(context); // Close drawer
              // Go to root/device list
              if (ModalRoute.of(context)?.settings.name != '/') {
                 Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
              }
            },
          ),
          // ListTile(
          //   leading: const Icon(Icons.dashboard),
          //   title: const Text('仪表盘'),
          //   onTap: () {
          //     Navigator.pop(context); // Close drawer
          //     // Only navigate if not already on dashboard to avoid stack buildup
          //     if (ModalRoute.of(context)?.settings.name != '/dashboard') {
          //        Navigator.pushReplacementNamed(context, '/dashboard');
          //     }
          //   },
          // ),
          ListTile(
            leading: const Icon(Icons.help),
            title: const Text('帮助'),
            onTap: () {
              Navigator.pop(context);
              if (ModalRoute.of(context)?.settings.name != '/help') {
                Navigator.pushReplacementNamed(context, '/help');
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('语言设置'),
            onTap: () {
              Navigator.pop(context);
              if (ModalRoute.of(context)?.settings.name != '/language') {
                Navigator.pushReplacementNamed(context, '/language');
              }
            },
          ),
           ListTile(
            leading: const Icon(Icons.info),
            title: const Text('关于'),
            onTap: () {
              Navigator.pop(context);
              if (ModalRoute.of(context)?.settings.name != '/about') {
                Navigator.pushReplacementNamed(context, '/about');
              }
            },
          ),
        ],
      ),
    );
  }
}
