import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Help')),
      drawer: const AppDrawer(),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'How to use OPAssistant',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('1. Connect to your OpenWrt device using the Add Device screen.'),
            Text('2. View system status on the Dashboard.'),
            Text('3. Use the sidebar to navigate to other settings.'),
          ],
        ),
      ),
    );
  }
}
