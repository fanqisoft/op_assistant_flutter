import 'package:fpdart/src/either.dart';

import 'package:op_assistant/core/error/failures.dart';

import '../../../core/network/openwrt_api_client.dart';
import '../../../domain/repositories/network/network_repository.dart';
import '../../models/api/requestBody.dart';

class NetworkRepositoryImpl extends NetworkRepository {
  final OpenWrtApiClient _openWrtApiClient;

  NetworkRepositoryImpl({required OpenWrtApiClient openWrtApiClient}) : _openWrtApiClient = openWrtApiClient;

  @override
  Future<Either<Failure, List<dynamic>>> getNetworksAndDeviceGroupsInfo() async {
    var requestBodyPack = [
      RequestBody.create(id: 1, type: 'network.interface', action: 'dump',actionParams: {}),
      RequestBody.create(id: 2, type: 'luci-rpc', action: 'getNetworkDevices',actionParams: {}),
      RequestBody.create(id: 3, type: 'network.device', action: 'status',actionParams: {}),  // 这个接口报错
    ];
    var result = await _openWrtApiClient.callApi(requestBodyPack);
    return Right(result);
  }

  @override
  Future<Either<Failure, List<dynamic>>> getWirelessDevicesInfo() async {
    var result = await _openWrtApiClient.callApi(RequestBody.create(id: 1, type: 'luci-rpc', action: 'getWirelessDevices',actionParams: {}));
    return Right(result);
  }

  @override
  Future<Either<Failure, List<dynamic>>> getNetworkInfo() async{
    var requestBodyPack = [
      RequestBody.create(id: 1, type: 'network.interface', action: 'dump',actionParams: {}),
      RequestBody.create(id: 2, type: 'luci-rpc', action: 'getNetworkDevices',actionParams: {}),
      RequestBody.create(id: 3, type: 'network.device', action: 'status',actionParams: {}),  // 这个接口报错
      RequestBody.create(id: 4, type: 'luci-rpc', action: 'getWirelessDevices',actionParams: {}),
    ];
    var result = await _openWrtApiClient.callApi(requestBodyPack);
    return Right(result);
  }
}