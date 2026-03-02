import 'package:fpdart/src/either.dart';
import 'package:op_assistant/core/error/failures.dart';
import 'package:op_assistant/domain/repositories/statistics/statistics_repository.dart';

import '../../../core/network/openwrt_api_client.dart';
import '../../models/api/requestBody.dart';

class StatisticsRepositoryImpl implements StatisticsRepository{

  final OpenWrtApiClient _openWrtApiClient;

  StatisticsRepositoryImpl({required OpenWrtApiClient openWrtApiClient}) : _openWrtApiClient = openWrtApiClient;

  @override
  Future<Either<Failure, List<dynamic>>> getRealtimeStats(String mode,String? device) async{
    var result = await _openWrtApiClient.callApi(RequestBody.create(id: 1, type: 'luci', action: 'getRealtimeStats',actionParams: {
      "mode":mode,
      if(mode != "load") "device": device
    }));
    return Right(result as List<dynamic>);
  }
}