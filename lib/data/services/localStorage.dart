import 'dart:convert';
import 'dart:ffi';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {

  late final SharedPreferences _prefs;

  Future<void> initPrefs() async {
    _prefs = await SharedPreferences.getInstance();
  }
  /// 添加
  Future<bool> save<T>(String key, T value) {
    if (value is String) return _prefs.setString(key, value);
    if (value is int) return _prefs.setInt(key, value);
    if (value is bool) return _prefs.setBool(key, value);
    if (value is double) return _prefs.setDouble(key, value);

    // 关键点：对 StringList 的原生支持
    if (value is List<String>) return _prefs.setStringList(key, value);

    // 对于普通 List 或 Map，使用 JSON 序列化
    if (value is List || value is Map) {
      return _prefs.setString(key, jsonEncode(value));
    }

    throw UnsupportedError("不支持的存储类型: ${value.runtimeType}");
  }

  /// 修改后的泛型读取方法
  T? get<T>(String key) {
    // 1. 如果请求的是 List<String>，直接调用原生方法
    if (T == _typeOf<String>()) return _prefs.getString(key) as T?;
    if (T == _typeOf<Int>()) return _prefs.getInt(key) as T?;
    if (T == _typeOf<Bool>()) return _prefs.getBool(key) as T?;
    if (T ==  _typeOf<Double>()) return _prefs.getDouble(key) as T?;
    if (T ==  _typeOf<List<String>>()) {
      return _prefs.getStringList(key) as T?;
    }
    if (T ==  _typeOf<List>() || T ==  _typeOf<Map>() ) {
      return jsonDecode(_prefs.getString(key)!) as T?;
    }
    return null;
  }


  Type _typeOf<T>() => T;

  // 清除特定key
  Future<bool> remove(String key) => _prefs.remove(key);

  /// 清空所有
  Future<bool> clear() => _prefs.clear();
}