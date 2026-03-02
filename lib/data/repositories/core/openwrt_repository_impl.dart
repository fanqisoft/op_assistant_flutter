import 'package:fpdart/fpdart.dart';
import 'package:op_assistant/core/network/openwrt_api_client.dart';
import 'package:op_assistant/core/services/device_service.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/error/failures.dart';
import '../../../domain/entities/core/device_model.dart';
import '../../../domain/entities/core/system_info_entity.dart';
import '../../../domain/entities/core/system_info_model.dart';
import '../../../domain/repositories/core/openwrt_repository.dart';
import '../../../utils/tools.dart';
import '../../models/api/requestBody.dart';

/// OpenWrt 仓库实现
class OpenWrtRepositoryImpl implements OpenWrtRepository {

  final OpenWrtApiClient _openWrtApiClient;
  final DeviceService _deviceService;

  OpenWrtRepositoryImpl({required OpenWrtApiClient openWrtApiClient, required DeviceService deviceService}) : _openWrtApiClient = openWrtApiClient , _deviceService = deviceService;

  DeviceModel? get selectDevice => _deviceService.currentDevice;
  
  @override
  Future<Either<Failure, Map<String,dynamic>>> login() async {
    try {
      final response = await _openWrtApiClient.callApi(
          RequestBody.create(id: 1,
              sessionId: '00000000000000000000000000000000',
              type: ApiConstants.typeSession,
              action: ApiConstants.actionLogin,
              actionParams:
              {
                'username': selectDevice!.username,
                'password': selectDevice!.password,
                'timeout': ApiConstants.expireSessionidTime
              }
          ));
      if (response is List && response.isNotEmpty) {
        var data = Tools.convertResponse(response[0]);
        if (data.containsKey('ubus_rpc_session')) {
          var appsMap = data['acls']['access-group'] as Map<String, dynamic>;
          var apps = appsMap.keys.where((app) => app.startsWith('luci-app')).toList();
          return Right({
            "session": data['ubus_rpc_session'] as String,
            "timeout": data['timeout'] as int,
            "apps": apps
          });
        }
      }
      throw AuthenticationException('登录响应异常：未获取到有效 Session');
    } on AuthenticationException catch (e) {
      return Left(AuthenticationFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await _openWrtApiClient.callApi(
          RequestBody.create(id: 1, type: ApiConstants.typeSession,action: 'destroy',actionParams: {})
      );
      return const Right(null);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, SystemInfoEntity>> getSystemInfo() async {
    try {
      final response = await _openWrtApiClient.callApi(
          RequestBody.create(id: 1, type: ApiConstants.typeLuciRpc,action: ApiConstants.actionGetSystemInfo,actionParams: {})
      );
      final systemInfo = SystemInfoModel.fromJson(response as Map<String, dynamic>);
      return Right(systemInfo.toEntity());
    } on UbusAccessDeniedException catch (e) {
      return Left(AuthenticationFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, List<dynamic>>> getNetworkInterfaces() async {
    try {
      final response = await _openWrtApiClient.callApi(
          RequestBody.create(id: 1, type: ApiConstants.typeLuciRpc,action: ApiConstants.actionGetNetworkDevices,actionParams: {})
      );
      return Right(response as List<dynamic>);
    } on UbusAccessDeniedException catch (e) {
      return Left(AuthenticationFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, Map<String, dynamic>>> getTraffic() async {
    try {
      final response = await _openWrtApiClient.callApi(
          RequestBody.create(id: 1, type: ApiConstants.typeLuciRpc,action: ApiConstants.actionGetNetworkDevices,actionParams: {})
      );

      final traffic = response as Map<String, dynamic>;
      return Right(traffic);
    } on UbusAccessDeniedException catch (e) {
      return Left(AuthenticationFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, Map<String, dynamic>>> getServices() async {
    try {
      final response = await _openWrtApiClient.callApi(
          RequestBody.create(id: 1, type: ApiConstants.typeService,action: ApiConstants.actionList,actionParams: {})
      );

      final services = response as Map<String, dynamic>;
      return Right(services);
    } on UbusAccessDeniedException catch (e) {
      return Left(AuthenticationFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, void>> rebootDevice() async {
    try {
      await _openWrtApiClient.callApi(
          RequestBody.create(id: 1, type: ApiConstants.typeSystem,action: ApiConstants.actionReboot,actionParams: {})
      );
      return const Right(null);
    } on UbusAccessDeniedException catch (e) {
      return Left(AuthenticationFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, Map<String, dynamic>>> executeCommand(
    String command,
    List<String> params,
  ) async {
    try {
      final response = await _openWrtApiClient.callApi(
          RequestBody.create(id: 1, type: ApiConstants.typeFile,action: ApiConstants.actionExec,actionParams:
          {
            'command': command,
            'params': params,
          })
      );

      final result = response as Map<String, dynamic>;
      return Right(result);
    } on UbusAccessDeniedException catch (e) {
      return Left(AuthenticationFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> resetDevice() async {
    try {
      await _openWrtApiClient.callApi(
          RequestBody.create(id: 1, type: ApiConstants.typeFile,action: ApiConstants.actionExec,actionParams:
          {
            'command': '/sbin/firstboot',
            'params': ['-r', '-y'],
            'env': null
          })
      );
      return const Right(null);
    } on UbusAccessDeniedException catch (e) {
      return Left(AuthenticationFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Either<Failure, List<String>> getCurrentSessionPlugins(){
    return Right(selectDevice!.apps);
  }
}
