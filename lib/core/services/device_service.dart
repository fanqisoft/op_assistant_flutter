import 'dart:async';
import 'dart:convert';
import '../constants/app_constants.dart';
import '../error/exceptions.dart';
import '../../domain/entities/core/device_model.dart';
import '../../data/services/localStorage.dart';

/// 设备本地数据源
class DeviceService{

  final LocalStorage _localStorage;

  DeviceModel? _cachedDevice;

  DeviceService({required LocalStorage localStorage}):_localStorage = localStorage{
    _initCache();
  }

  void _initCache() {
    try {
      final jsonString = _localStorage.get<String>(AppConstants.storageKeySelectedDevice);
      if (jsonString != null) {
        _cachedDevice = DeviceModel.fromJson(jsonDecode(jsonString));
      }
    } catch (err) {
      _cachedDevice = null;
    }
  }

  DeviceModel? get currentDevice => _cachedDevice;

  @override
  DeviceModel? getSelectedDevice() {
    if(_cachedDevice == null){
      try {
        final jsonString = _localStorage.get<String>(AppConstants.storageKeySelectedDevice);
        if (jsonString == null) {
          return null;
        }

        final json = jsonDecode(jsonString);
        _cachedDevice = DeviceModel.fromJson(json);
      } catch (e) {
        throw CacheException('获取选中设备失败: ${e.toString()}');
      }
    }
    return _cachedDevice;
  }

  @override
  List<DeviceModel> getDevices()  {

    try {
      final jsonString = _localStorage.get<String>(AppConstants.storageKeyDevices);
      if (jsonString == null) {
        return [];
      }
      
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((json) => DeviceModel.fromJson(json)).toList();
    } catch (e) {
      throw CacheException('获取设备列表失败: ${e.toString()}');
    }
  }
  
  @override
  Future<void> saveDevices(List<DeviceModel> devices) async {
    try {
      final jsonList = devices.map((device) => device.toJson()).toList();
      final jsonString = json.encode(jsonList);
      await _localStorage.save(AppConstants.storageKeyDevices, jsonString);
    } catch (e) {
      throw CacheException('保存设备列表失败: ${e.toString()}');
    }
  }

  @override
  Future<void> saveSelectedDevice(DeviceModel? device) async {
    if(device == null){
      await clearSelectedDevice();
      _cachedDevice = null;
    }
    else {
      try {
        final jsonString = json.encode(device.toJson());
        await _localStorage.save(AppConstants.storageKeySelectedDevice, jsonString);
        _cachedDevice = device;
      } catch (e) {
        throw CacheException('保存选中设备失败: ${e.toString()}');
      }
    }
  }
  
  @override
  Future<void> clearSelectedDevice() async {
    try {
      await _localStorage.remove(AppConstants.storageKeySelectedDevice);

      _cachedDevice = null;
    } catch (e) {
      throw CacheException('清除选中设备失败: ${e.toString()}');
    }
  }
}
