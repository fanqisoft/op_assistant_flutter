import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/network/openwrt_api_client.dart';
import '../../../../domain/repositories/application/plugin/plugin_nikki_repository.dart';
import '../../../models/api/requestBody.dart';

class PluginNikkiRepositoryImpl implements PluginNikkiRepository{
  final OpenWrtApiClient _openWrtApiClient;

  PluginNikkiRepositoryImpl({required OpenWrtApiClient openWrtApiClient}) : _openWrtApiClient = openWrtApiClient;

  @override
  Future<Either<Failure, List<dynamic>>> getConfigData() async{
    var requestBodyPack = [
      RequestBody.create(id: 1, type: 'uci', action: 'get',actionParams: {
        'config': "nikki"
      }),
      RequestBody.create(id: 2, type: "luci.nikki", action: "version",actionParams: {}),
      RequestBody.create(id: 3, type: "rc", action: 'list',actionParams: {
        'name': "nikki"
      }),
    ];
    var result =  await _openWrtApiClient.callApi(requestBodyPack);
    return Right(result);
  }

  @override
  Future<Either<Failure, List<dynamic>>> getExecStatus() async{
    var requestBody = RequestBody.create(id: 3, type: "rc", action: 'list',actionParams: {
      'name': "nikki"
    });
    var result =  await _openWrtApiClient.callApi(requestBody);
    return Right(result);
  }

  @override
  Future<Either<Failure, List<dynamic>>> getSubscriptionData() async{
    var requestBody = RequestBody.create(id: 1, type: 'uci', action: 'get',actionParams: {
      'config': "nikki"
    });
    var result =  await _openWrtApiClient.callApi(requestBody);
    return Right(result);
  }

  @override
  Future<Either<Failure, List<dynamic>>> getVersionData() async{

    var requestBody = RequestBody.create(id: 2, type: "luci.nikki", action: "version",actionParams: {});

    var result =  await _openWrtApiClient.callApi(requestBody);
    return Right(result);
  }

  @override
  Future<Either<Failure, void>> setProgramStatus(bool status) async{
    var enabled = status ? "1" : "0";
    var requestBodyPack = [
      RequestBody.create(id: 1, type: "uci", action: "set",actionParams: {
        "config" : "nikki",
        "section": "config",
        "values":{
          "core_only": "0",
          "enabled": enabled,
          "scheduled_restart":"0",
          "test_profile":"1"
        }
      }),
      RequestBody.create(id: 2, type: "uci", action: "set",actionParams: {
        "config" : "nikki",
        "section": "procd",
        "values":{
            "env_disable_loopback_detector": "0",
            "env_disable_quic_go_ecn": "0",
            "env_disable_quic_go_gso": "0",
            "env_skip_system_ipv6_check": "0",
            "fast_reload": "0",
        }
      }),

      // 查看暂存区，没有什么用
      // RequestBody.create(id: 3, type: "uci", action: "changes",actionParams: {}),

      // 验证权限，也没什么用
      // RequestBody.create(id: 4, type: "session", action: "access",actionParams: {
      //   "function":  "write",
      //   "object":  "nikki",
      //   "scope": "uci"
      // }),

      RequestBody.create(id: 5, type: "uci", action: "apply",actionParams: {
        "config": "nikki"
      }),
    ];

    await _openWrtApiClient.callApi(requestBodyPack);
    return Right(null);
  }

  @override
  Future<Either<Failure, void>> setSubscriptionConfig(String subscriptionName) async{
    var requestBodyPack = [
      RequestBody.create(id: 1, type: "uci", action: "set",actionParams: {
        "config" : "nikki",
        "section": "config",
        "values":{
          "core_only": "0",
          "enabled": "1",
          "profile": "subscription:${subscriptionName}",
          "scheduled_restart":"0",
          "test_profile":"1"
        }
      }),
      RequestBody.create(id: 2, type: "uci", action: "set",actionParams: {
        "config" : "nikki",
        "section": "procd",
        "values":{
          "env_disable_loopback_detector": "0",
          "env_disable_quic_go_ecn": "0",
          "env_disable_quic_go_gso": "0",
          "env_skip_system_ipv6_check": "0",
          "fast_reload": "0",
        }
      }),

      RequestBody.create(id: 5, type: "uci", action: "apply",actionParams: {
        "config": "nikki"
      }),
    ];

    await _openWrtApiClient.callApi(requestBodyPack);
    return Right(null);
  }
}