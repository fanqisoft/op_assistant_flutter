import 'package:flutter/material.dart';
import '../../widgets/app_drawer.dart';
import 'home_screen.dart'; // Will be OverviewScreen
import 'statistics_screen.dart';
import 'terminal_screen.dart';
import 'network_screen.dart';
import 'applications_screen.dart';
// import 'package:provider/provider.dart';
// import '../../providers/device_provider.dart';

class DeviceManagementScreen extends StatefulWidget {
  const DeviceManagementScreen({super.key});

  @override
  State<DeviceManagementScreen> createState() => _DeviceManagementScreenState();
}

class _DeviceManagementScreenState extends State<DeviceManagementScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const OverviewScreen(), // Was HomeScreen
    const StatisticsScreen(),
    const TerminalScreen(),
    const NetworkScreen(),
    const ApplicationsScreen(),
  ];

  final List<String> _titles = [
    '概览 (Overview)',
    '统计 (Statistics)',
    '客户端 (Clients)',
    '网络 (Network)',
    '应用 (Applications)',
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Dynamic title based on tab or fixed?
    // Let's use the tab title
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        centerTitle: true,
      ),
      drawer: const AppDrawer(),
      body: _pages[_selectedIndex], 
      
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // Needed for 4+ items
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: '概览', // Overview
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: '统计', // Statistics
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.devices),
            label: '终端', // Clients
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.network_check),
            label: '网络', // Network
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.apps),
            label: '应用', // Apps
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        onTap: _onItemTapped,
      ),
    );
  }
}
