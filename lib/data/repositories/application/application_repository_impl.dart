import 'package:fpdart/fpdart.dart';

import '../../../core/error/failures.dart';
import '../../../core/network/openwrt_api_client.dart';
import '../../../domain/repositories/application/application_repository.dart';
import '../../models/api/requestBody.dart';

class ApplicationRepositoryImpl extends ApplicationRepository {

  final OpenWrtApiClient _openWrtApiClient;

  ApplicationRepositoryImpl({required OpenWrtApiClient openWrtApiClient}) : _openWrtApiClient = openWrtApiClient;


  @override
  Future<Either<Failure, List<dynamic>>> getRouteTableData() async{
    var requestBody = RequestBody.create(id: 1, type: 'file', action: 'exec',actionParams: {
      'command': '/sbin/ip',
      'params': ['-4', 'route', 'show', 'table', 'all'],
      'env': null
    });
    var result = await _openWrtApiClient.callApi(requestBody);
    return Right(result);
  }

  @override
  Future<Either<Failure, List<dynamic>>> getProcessList() async{
    var requestBody = RequestBody.create(id: 1, type: 'luci', action: 'getProcessList',actionParams: {
    });
    var result = await _openWrtApiClient.callApi(requestBody);
    return Right(result);
  }

  Future<Either<Failure, List<dynamic>>> getStartupList() async{
    var requestBody = RequestBody.create(id: 1, type: 'rc', action: 'list',actionParams: {
    });
    var result = await _openWrtApiClient.callApi(requestBody);
    return Right(result);
  }



}