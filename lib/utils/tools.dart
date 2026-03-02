import 'dart:math';

import '../core/error/exceptions.dart';

class Tools {

  static Map<String,dynamic> convertResponse(Map<String,dynamic> data) {
    if(data['error'] != null){
      throw ServerException('JSON-RPC 错误: ${data['error']}');
    }
    List<dynamic> response = data['result'];
    if(response != null && response.isNotEmpty){
      final int statusCode = response[0];
      if (statusCode == 0) {
        return response.length > 1 ? response[1] : {};
      } else if (statusCode == 6 || statusCode == -32002) {
        print('权限拒绝：Session已过期或无效');
        // throw UbusAccessDeniedException('权限拒绝：Session已过期或无效');
      } else {
        print('ubus 调用失败，错误码: $statusCode');
        // throw ServerException('ubus 调用失败，错误码: $statusCode');
      }
    }
    return {};
  }

  static String formatBytes(int bytes) {
    if (bytes <= 0) return '0 B';

    const List<String> sizes = ['B', 'KB', 'MB', 'GB', 'TB'];
    const int k = 1024;

    // 计算 log 索引
    int i = (log(bytes) / log(k)).floor();

    // 确保索引不超出 sizes 列表范围
    if (i >= sizes.length) i = sizes.length - 1;

    // 计算结果并保留一位小数
    double res = bytes / pow(k, i);

    // toStringAsFixed(1) 会保留一位小数，如果是整数也会显示 .0
    // 如果你想去掉多余的 .0，可以使用 replaceFirst('.0', '')
    return '${res.toStringAsFixed(1).replaceFirst('.0', '')} ${sizes[i]}';
  }


  static String formatBandwidth(num? bytesPerSecond) {
    // 处理 null、零或负数的情况
    if (bytesPerSecond == null || bytesPerSecond <= 0) {
      return '0 B/s';
    }
    const k = 1024;
    const sizes = ['B/s', 'KB/s', 'MB/s', 'GB/s'];

    // 计算对数索引
    int i = (log(bytesPerSecond) / log(k)).floor();

    // 确保索引不越界（针对非常大的数值）
    i = min(i, sizes.length - 1);

    if (i == 0) {
      return '${bytesPerSecond.round()} B/s';
    }

    double value = bytesPerSecond / pow(k, i);

    if (i == 1) {
      return '${value.round()} ${sizes[i]}';
    } else {
      // 保留一位小数
      return '${value.toStringAsFixed(1)} ${sizes[i]}';
    }
  }

  static String formatLeaseTime(int s) {
    // 计算各项数值 (使用 ~/ 进行取整除法)
    final int d = s ~/ 86400;
    final int h = (s % 86400) ~/ 3600;
    final int m = (s % 3600) ~/ 60;
    final int sec = s % 60;

    // 根据 JS 逻辑进行条件返回
    if (d > 0) {
      return '${d}d ${h}h ${m}m ${sec}s';
    } else if (h > 0) {
      return '${h}h ${m}m ${sec}s';
    } else if (m > 0) {
      return '${m}m ${sec}s';
    } else {
      return '${sec}s';
    }
  }

  static String getWifiBand(int freq) {
    // 频率通常以 MHz 为单位，例如 5180, 5745
    if (freq >= 2400 && freq <= 2495) {
      return "2.4G";
    } else if (freq >= 5170 && freq <= 5250) {
      return "5.2G (U-NII-1)";
    } else if (freq >= 5251 && freq <= 5330) {
      return "5.3G (U-NII-2A)";
    } else if (freq >= 5490 && freq <= 5730) {
      return "5.5G (U-NII-2C)";
    } else if (freq >= 5735 && freq <= 5895) {
      return "5.8G (U-NII-3/4)";
    } else if (freq >= 5925 && freq <= 7125) {
      return "6G (Wi-Fi 6E/7)";
    } else {
      return "Unknown Band ($freq MHz)";
    }
  }
}