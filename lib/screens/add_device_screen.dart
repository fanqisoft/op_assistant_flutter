import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../domain/entities/core/device_entity.dart';
import '../providers/notifier/device_notifier.dart';

class AddDeviceScreen extends ConsumerStatefulWidget {
  const AddDeviceScreen({super.key});

  @override
  ConsumerState<AddDeviceScreen> createState() => _AddDeviceScreenState();
}

class _AddDeviceScreenState extends ConsumerState<AddDeviceScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _ipController;
  late final TextEditingController _usernameController;
  late final TextEditingController _passwordController;
  late final TextEditingController _nameController;
  late final TextEditingController _portController;
  bool _useSsl = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _ipController = TextEditingController();
    _usernameController = TextEditingController(text: 'root');
    _passwordController = TextEditingController();
    _nameController = TextEditingController(text: 'OpenWrt');
    _portController = TextEditingController(text: '80');
  }

  @override
  void dispose() {
    _ipController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _portController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      final device = DeviceEntity(
        host: _ipController.text.trim(),
        username: _usernameController.text.trim(),
        password: _passwordController.text,
        name: _nameController.text.trim(),
        port: int.parse(_portController.text) ?? 80,
        useHttps: _useSsl,
        id: const Uuid().v4(),
      );

      await ref.read(deviceProvider.notifier).addDevice(device);
      if (!mounted) return; // Flutter 开发规范，防止在异步操作完成后，页面已经关闭的情况下执行 Navigator.pop 导致崩溃。
      Navigator.pop(context);
    }
  }


  void _useSslOnChanged(bool val){
    setState(() {
      _useSsl = val;
      _portController.text = val ? "443" : "80";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('添加设备')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: '设备名称'),
                validator: (value) => value!.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: _ipController,
                decoration: const InputDecoration(
                  labelText: '请输入主机地址',
                  hintText: 'IP/域名/IPV6',
                ),
                validator: (value) => value!.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: _usernameController,
                decoration: const InputDecoration(labelText: '用户名（默认root）'),
                validator: (value) => value!.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: _passwordController,
                decoration: const InputDecoration(
                    labelText: '密码',
                    hintText: '请输入密码，如果无密码，请留空'
                ),
                obscureText: true,
              ),
              SwitchListTile(
                title: const Text('Use SSL (HTTPS)'),
                value: _useSsl,
                onChanged: _useSslOnChanged,
              ),
              TextFormField(
                controller: _portController,
                decoration: const InputDecoration(labelText: '端口号'),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50), // 使按钮宽度占满
                ),
                child: const Text('保存设备'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
