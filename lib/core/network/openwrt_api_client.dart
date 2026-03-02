import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:op_assistant/domain/entities/core/device_model.dart';
import '../../data/models/api/requestBody.dart';
import '../../utils/tools.dart';
import '../constants/api_constants.dart';
import '../error/exceptions.dart';
import '../services/device_service.dart';

class OpenWrtApiClient extends QueuedInterceptor{

  late final Dio _dio;

  late final Dio _authDio;

  final DeviceService _deviceService;

  Future<String>? _refreshFuture;

  OpenWrtApiClient({required DeviceService deviceService}): _deviceService = deviceService{

    _dio = Dio(BaseOptions(
      connectTimeout: ApiConstants.connectTimeout,
      receiveTimeout: ApiConstants.receiveTimeout,
      sendTimeout: ApiConstants.receiveTimeout,
    ));

    (_dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
      final client = HttpClient();
      client.badCertificateCallback = (X509Certificate cert, String host, int port) => true;
      client.maxConnectionsPerHost = 5;
      return client;
    };

    _authDio = Dio(BaseOptions(
      connectTimeout: ApiConstants.connectTimeout,
      receiveTimeout: ApiConstants.receiveTimeout,
      sendTimeout: ApiConstants.receiveTimeout,
    ));
    _authDio.httpClientAdapter = _dio.httpClientAdapter;

    _dio.interceptors.add(this);
  }

  /// 构建请求 URL(支持IPv6)
  String _buildUrl() {
    final protocol = _deviceService.currentDevice!.useHttps ? 'https' : 'http';
    String host = _deviceService.currentDevice!.host;
    if (host.contains(':') && !host.contains('[')) {
      host = '[$host]';
    }
    final url = '$protocol://$host:${_deviceService.currentDevice!.port}${ApiConstants.ubusPath}';
    return url;
  }

  /// 发送 API 请求
  Future<dynamic> callApi(dynamic requestBody) async {
    if(_deviceService.currentDevice != null){
      final url = _buildUrl();
      List<RequestBody> requestBodyPack = [];
      requestBody is RequestBody ?  requestBodyPack.add(requestBody) : requestBodyPack = requestBody;

      try {
        final response = await _dio.post(
          url,
          data: requestBodyPack,
          options: Options(
            headers: {
              ApiConstants.headerContentType: ApiConstants.contentTypeJson,
              ApiConstants.headerAccept: ApiConstants.contentTypeJson,
              ApiConstants.headerUserAgent: ApiConstants.userAgentValue,
              if (_deviceService.currentDevice!.sessionId != null)
                ApiConstants.headerCookie: 'sysauth=${_deviceService.currentDevice!.sessionId}',
            },
            // 强制不跟随重定向，防止 Session 丢失
            followRedirects: false,
          ),
        );
        final data = response.data;
        if (data == null) {
          throw ServerException('服务器返回数据为空');
        }

        if (data is List && data.isNotEmpty) {
          return data;
        }
      } on DioException catch (e) {
        throw _handleDioError(e);
      }
    }
  }

  Exception _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return NetworkException('网络连接超时，请检查路由器地址是否正确');
      case DioExceptionType.badResponse:
        return ServerException('服务器响应错误: ${e.response?.statusCode}');
      case DioExceptionType.connectionError:
        return NetworkException('网络连接失败，请确认设备与路由器在同一局域网');
      default:
        return NetworkException('网络异常: ${e.message}');
    }
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    var request = await _injectionSessionidOnRequest(options);
    return handler.next(request);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      try {
        String newToken = await _refreshSessionIdLocked();
        final options = await _injectionSessionidOnRequest(err.requestOptions);
        final response = await _dio.fetch(options);
        return handler.resolve(response);
      } catch (e) {
        return handler.reject(err);
      }
    }

    return super.onError(err, handler);
  }

  Future<RequestOptions> _injectionSessionidOnRequest(RequestOptions options) async {
    List<RequestBody> requestData = options.data as List<RequestBody>;
    // 比较两个时间
    if(_deviceService.currentDevice?.timeout != null){
      if (_deviceService.currentDevice!.timeout!.isBefore(DateTime.now())) {
        await _refreshSessionIdLocked();
      }
    }

    for (var (index,requestBody) in requestData.indexed){
      if(requestBody.params.containsKey('sessionId') && requestBody.params['sessionId'] == null){
        requestBody.params['sessionId'] =  _deviceService.currentDevice!.sessionId;
      }
    }
    options.data = requestData;
    return options;
  }


  /// 刷新 Session ID 的核心逻辑（带锁机制）
  Future<String> _refreshSessionIdLocked() async {
    // 1. 如果当前已经在刷新了，直接返回现有的 Future
    if (_refreshFuture != null) {
      return _refreshFuture!;
    }

    // 2. 否则，开启一个新的刷新任务
    _refreshFuture = _refreshSessionId();

    try {
      return await _refreshFuture!;
    } finally {
      // 3. 无论成功或失败，完成后务必清空 Future，以便下次过期时再次刷新
      _refreshFuture = null;
    }

    // _refreshFuture = _refreshSessionId().whenComplete(() {
    //   _refreshFuture = null;
    // });
    //
    // return _refreshFuture!;
  }


  Future<String> _refreshSessionId() async {
    final url = _buildUrl();
    List<RequestBody> requestBodyPack = [
      RequestBody.create(id: 1,
          sessionId: '00000000000000000000000000000000',
          type: ApiConstants.typeSession,
          action: ApiConstants.actionLogin,
          actionParams:
          {
            'username': _deviceService.currentDevice!.username,
            'password': _deviceService.currentDevice!.password,
            'timeout': ApiConstants.expireSessionidTime
          }
      ),
    ];
    try {
      final response = await _authDio.post(
        url,
        data: requestBodyPack,
        options: Options(
          headers: {
            ApiConstants.headerContentType: ApiConstants.contentTypeJson,
            ApiConstants.headerAccept: ApiConstants.contentTypeJson,
            ApiConstants.headerUserAgent: ApiConstants.userAgentValue,
            if (_deviceService.currentDevice!.sessionId != null)
              ApiConstants.headerCookie: 'sysauth=${_deviceService.currentDevice!.sessionId}',
          },
          followRedirects: false,
        ),
      );
      final data = response.data;
      if (data == null) {
        throw ServerException('服务器返回数据为空');
      }

      if (data is List && data.isNotEmpty) {
        var info = Tools.convertResponse(data[0]);
        if (info.containsKey('ubus_rpc_session')) {
          await _deviceService.saveSelectedDevice(
              DeviceModel.fromEntity(_deviceService.currentDevice!.copyWith(
                  sessionId: info['ubus_rpc_session'],
                  timeout: DateTime.now().add(
                      Duration(seconds: info['timeout'] as int))
              )));
          return info['ubus_rpc_session'] as String;
        }
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
    return "";
  }
}