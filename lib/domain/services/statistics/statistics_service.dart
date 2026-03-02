import 'dart:math';

import 'package:fpdart/fpdart.dart';
import 'package:op_assistant/core/extension/either_extension.dart';
import 'package:op_assistant/domain/entities/statistics/bandwidth_entity.dart';
import 'package:op_assistant/domain/entities/statistics/system_load_entity.dart';
import 'package:op_assistant/domain/repositories/core/openwrt_repository.dart';
import 'package:op_assistant/domain/repositories/statistics/statistics_repository.dart';

import '../../../core/error/failures.dart';
import '../../../utils/tools.dart';
import '../../entities/statistics/network_interface_entity.dart';

class StatisticsService {

  final OpenWrtRepository _openWrtRepository;

  final StatisticsRepository _statisticsRepository;

  StatisticsService({required OpenWrtRepository openWrtRepository,required StatisticsRepository statisticsRepository})
      : _openWrtRepository = openWrtRepository,_statisticsRepository = statisticsRepository;

  Future<Either<Failure, List<NetworkInterfaceEntity>>> getNetworkInterfaces() async {
    var _networkInterfaces = await _openWrtRepository.getNetworkInterfaces().unwrap();
    var result = _extractNetworkInterfaces(Tools.convertResponse(_networkInterfaces[0]));
    return Right(result);
  }

  // 带宽
  Future<Either<Failure, BandwidthEntity>> getBandwidthInfo(String mode,String device) async {
    var temp = await _statisticsRepository.getRealtimeStats(mode, device).unwrap();
    var bandwidthInfoList =  Tools.convertResponse(temp[0])['result'] as List;
    BandwidthEntity bandwidthEntity = BandwidthEntity();
    // --- 处理带宽 (Bandwidth) ---
    if (bandwidthInfoList != null && bandwidthInfoList is List && bandwidthInfoList.isNotEmpty && bandwidthInfoList.length > 1) {
      // data 结构通常是: [ [timestamp, rx_bytes, tx_bytes], ... ]
      var previous = [],current = [];
      var timeDelta = 0;
      double rxRate = 0.0,txRate = 0.0;

      current = (bandwidthInfoList as List).last;
      previous = bandwidthInfoList[bandwidthInfoList.length - 2];
      timeDelta = current[0] - previous[0];
      if(timeDelta > 0){
        bandwidthEntity.currentRxRate = (current[1] - previous[1]) / timeDelta;
        bandwidthEntity.currentTxRate = (current[3] - previous[3]) / timeDelta;
      }

      // for(var i = 1; i < bandwidthInfoList.length; i++){
      //   current = bandwidthInfoList[i];
      //   previous = bandwidthInfoList[i-1];
      //   timeDelta = current[0] - previous[0];
      //   if(timeDelta > 0){
      //     rxRate = (current[1] - previous[1]) / timeDelta;
      //     txRate = (current[3] - previous[3]) / timeDelta;
      //     if(i == bandwidthInfoList.length - 1){
      //       bandwidthEntity.currentRxRate = rxRate;
      //       bandwidthEntity.currentTxRate = rxRate;
      //     }
      //   }
      // }
    }
    return Right(bandwidthEntity);
  }

  // 负载
  Future<Either<Failure, SystemLoadEntity>> getSystemLoadInfo(String mode) async {
    var temp = await _statisticsRepository.getRealtimeStats(mode, null).unwrap();
    var systemLoadInfoList =  Tools.convertResponse(temp[0])['result'] as List;
    SystemLoadEntity systemLoadEntity = SystemLoadEntity();
    if(systemLoadInfoList != null && systemLoadInfoList is List && systemLoadInfoList.isNotEmpty && systemLoadInfoList.length > 1){
      var lastSystemLoadInfo = (systemLoadInfoList as List).last;
      if(lastSystemLoadInfo != null && lastSystemLoadInfo.length > 3){
        systemLoadEntity.current1m = double.parse((lastSystemLoadInfo[1] / 100.0).toStringAsFixed(2));
        systemLoadEntity.current5m = double.parse((lastSystemLoadInfo[2] / 100.0).toStringAsFixed(2));
        systemLoadEntity.current15m = double.parse((lastSystemLoadInfo[3] / 100.0).toStringAsFixed(2));
      }

      // for (var (index,val) in (systemLoadInfoList as List).indexed) {
      //   if(index == systemLoadInfoList.length - 1 && val != null && val.length > 3){
      //     // 当前值 (取最后一条)
      //     systemLoadEntity.current1m = double.parse((val[1] / 100.0).toStringAsFixed(2));
      //     systemLoadEntity.current5m = double.parse((val[2] / 100.0).toStringAsFixed(2));
      //     systemLoadEntity.current15m = double.parse((val[3] / 100.0).toStringAsFixed(2));
      //   }
      // }
    }

    return Right(systemLoadEntity);
  }

  List<NetworkInterfaceEntity> _extractNetworkInterfaces(Map<String,dynamic> networkInterfacesMap){
    var deviceList = networkInterfacesMap.keys
        .where((devName) => devName != 'lo' && networkInterfacesMap[devName]['up'] != false) // 过滤
        .map((devName) {
      var dev = networkInterfacesMap[devName];
      return NetworkInterfaceEntity(name: devName, type: dev['type']?.toString() ?? '-', macAddr: dev['mac'] ?? '-');
    })
        .toList() // 先转成 List 才能排序
      ..sort((a, b) {
        // 排序逻辑
        if (a.name == 'br-lan') return -1;
        if (b.name == 'br-lan') return 1;
        return a.name.compareTo(b.name);
      });
    return deviceList;
  }
}