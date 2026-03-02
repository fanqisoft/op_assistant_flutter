import 'package:fpdart/fpdart.dart';
import 'package:op_assistant/domain/entities/application/process_table_entity.dart';
import 'package:op_assistant/domain/entities/application/route_table_entity.dart';
import 'package:op_assistant/domain/repositories/application/application_repository.dart';
import 'package:op_assistant/domain/repositories/core/openwrt_repository.dart';

import '../../../core/error/failures.dart';
import '../../../core/extension/either_extension.dart';
import '../../../utils/tools.dart';
import '../../entities/application/startup_table_entity.dart';

class ApplicationService {
  final ApplicationRepository _applicationRepository;

  final OpenWrtRepository _openWrtRepository;

  ApplicationService({required ApplicationRepository applicationRepository,required OpenWrtRepository openWrtRepository}):
        _applicationRepository = applicationRepository,
  _openWrtRepository = openWrtRepository;

  Future<Either<Failure, List<RouteTableEntity>>> getRouteTableData() async {
    var routeTableData = await _applicationRepository.getRouteTableData().unwrap();
    var temp = Tools.convertResponse(routeTableData[0]);
    var stdoutInfo = temp['stdout'] as String;

    var routeList = stdoutInfo
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .map((line) => RouteTableEntity.fromRawLine(line))
        .whereType<RouteTableEntity>() // 过滤 null 并转换类型为非空
        .toList();

    return Right(routeList);
  }

  Future<Either<Failure, List<ProcessTableEntity>>> getProcessTableData() async {
    var processTableData = await _applicationRepository.getProcessList().unwrap();
    var processes = Tools.convertResponse(processTableData[0])['result'] as List<dynamic>;
    List<ProcessTableEntity> processList = processes.map((map) {
      return ProcessTableEntity.fromMap(map,);
    }).toList();
    processList.sort();
    return Right(processList);
  }

  Future<Either<Failure, List<StartupTableEntity>>> getStartupListData() async{
    var startupTableData = await _applicationRepository.getStartupList().unwrap();
    var data = Tools.convertResponse(startupTableData[0]) as Map<String, dynamic>;
    List<StartupTableEntity> tempList = [];
    data.forEach((key, value) {
      tempList.add(StartupTableEntity(
        key: key,
        start: value['start'] ?? 999,
        enabled: value['enabled'] ?? false,
        running: value['running'] ?? false,
      ));
    });

    tempList.sort((a, b) => a.start.compareTo(b.start));
    return Right(tempList);
  }


  Future<Either<Failure, void>> rebootDevice() async{
    await _openWrtRepository.rebootDevice();
    return const Right(null);
  }

  Future<Either<Failure, void>> resetDevice() async{
    await _openWrtRepository.resetDevice();
    return const Right(null);
  }


  Either<Failure, List<String>> getCurrentSessionPlugins(){
    return _openWrtRepository.getCurrentSessionPlugins();
  }
}