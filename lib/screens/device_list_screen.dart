import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/notifier/device_notifier.dart';
import '../widgets/app_drawer.dart';

class DeviceListScreen extends ConsumerWidget {
  const DeviceListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 1. 监听状态
    final deviceAsync = ref.watch(deviceProvider);

    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        centerTitle: true,
        title: const Text('设备列表'),
      ),
      body: deviceAsync.when(
        loading: () => Container(
            color: Colors.black45,
            child: const Center(
              child: CircularProgressIndicator(),
            ),
          ),
        error: (err, stack) => Center(child: Text('Error: $err')),
        data: (deviceState){
          return Stack(
            children: [
              if(deviceState.devices.isEmpty && !deviceAsync.isLoading)
                const Center(child: Text('设备列表为空.'))
              else
                ListView.builder(
                  itemCount: deviceState.devices.length,
                  itemBuilder: (ctx, index) { // Rename context to ctx to avoid shadowing
                    final device = deviceState.devices[index];
                    return ListTile(
                      leading: const Icon(Icons.router),
                      title: Text(device.name),
                      subtitle: Text('${device.username}@${device.host}'),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => ref.read(deviceProvider.notifier).removeDevice(device.id),
                      ),
                      onTap: () async {
                        final notifier = ref.read(deviceProvider.notifier);
                        await notifier.selectDevice(device);
                        if (!context.mounted) return;

                        // 尝试登录
                        final success = await notifier.login();

                        if (!context.mounted) return;

                        if (success) {
                          Navigator.pushNamed(context, '/dashboard');
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Login failed: ${deviceState.lastError}')),
                          );
                        }
                      },
                    );
                  },
                ),
            ],
          );
        }
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/add_device'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
