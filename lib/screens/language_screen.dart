import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Language Settings')),
      drawer: const AppDrawer(),
      body: ListView(
        children: [
          ListTile(
            title: const Text('简体中文'),
            leading: const Icon(Icons.check),
            onTap: () {
              // TODO: Implement language switching
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('切换至简体中文')),
              );
            },
          ),
          ListTile(
            title: const Text('English'),
            onTap: () {
              // TODO: Implement language switching
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Language switching not implemented yet')),
              );
            },
          ),
        ],
      ),
    );
  }
}
