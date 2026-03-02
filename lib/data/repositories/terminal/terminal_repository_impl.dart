import 'package:fpdart/src/either.dart';
import 'package:op_assistant/core/error/failures.dart';
import 'package:op_assistant/domain/entities/terminal/wireless_device_entity.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/network/openwrt_api_client.dart';
import '../../../domain/repositories/terminal/terminal_repository.dart';
import '../../models/api/requestBody.dart';

class TerminalRepositoryImpl  extends TerminalRepository {

  final OpenWrtApiClient _openWrtApiClient;

  TerminalRepositoryImpl({required OpenWrtApiClient openWrtApiClient}) : _openWrtApiClient = openWrtApiClient;

  @override
  Future<Either<Failure, List<dynamic>>> getClientsByInterfaces(List<String> ifnames) async{
    List<RequestBody> requestBodyPack = [];
    for (var (index,ifname) in ifnames.indexed) {
      requestBodyPack.add(
        RequestBody.create(id: index + 1, type: 'iwinfo', action: 'assoclist',actionParams: {
          "device":ifname,
        }),
      );
    }
    var result = await _openWrtApiClient.callApi(requestBodyPack);
    return Right(result);
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getDHCPLeases() async{
    var requestBody = RequestBody.create(id: 1, type: ApiConstants.typeLuciRpc, action: ApiConstants.actionGetDHCPLeases,actionParams: {});
    var result = await _openWrtApiClient.callApi(requestBody);
    return Right(result);
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getWirelessDevices() async{
    var requestBody = RequestBody.create(id: 1, type: ApiConstants.typeLuciRpc, action: ApiConstants.actionGetWirelessDevices, actionParams: {});
    var result = await _openWrtApiClient.callApi(requestBody);
    return Right(result);
  }

  @override
  Future<Either<Failure, List<dynamic>>> getClientsByInterface(String ifname) async{
    var requestBody = RequestBody.create(id: 1, type: 'iwinfo', action: 'assoclist', actionParams: {
      "device":ifname,
    });
    var result = await _openWrtApiClient.callApi(requestBody);
    return Right(result);
  }

  @override
  Future<Either<Failure, List<dynamic>>> getWirelessDevicesAndDHCPLeases() async{
    var requestBodyPack = [
      RequestBody.create(id: 1,  type: ApiConstants.typeLuciRpc, action: ApiConstants.actionGetWirelessDevices, actionParams: {}),
      RequestBody.create(id: 2,  type: ApiConstants.typeLuciRpc, action: ApiConstants.actionGetDHCPLeases, actionParams: {}),
    ];
    var result = await _openWrtApiClient.callApi(requestBodyPack);
    return Right(result);
  }

  @override
  Future<Either<Failure, void>> kickClient(WirelessDeviceEntity device) async => await _openWrtApiClient.callApi(RequestBody.create(id: 1, type: 'hostapd.${device.interface}', action: 'del_client',actionParams: {
      "addr": device.mac,
      "deauth": true,
      "reason": 5,
      "ban_time": 60000
    }));
}