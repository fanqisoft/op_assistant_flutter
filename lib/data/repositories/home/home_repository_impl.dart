import 'package:fpdart/src/either.dart';
import 'package:op_assistant/core/error/failures.dart';
import 'package:op_assistant/core/network/openwrt_api_client.dart';
import '../../../domain/repositories/home/home_repository.dart';
import '../../models/api/requestBody.dart';

class HomeRepositoryImpl extends HomeRepository {

  final OpenWrtApiClient _openWrtApiClient;

  HomeRepositoryImpl({required OpenWrtApiClient openWrtApiClient}) : _openWrtApiClient = openWrtApiClient;

  @override
  Future<Either<Failure, List<dynamic>>> getOverviewInfo() async {
    var requestBodyPack = [
      RequestBody.create(id: 1, type: 'system', action: 'board',actionParams: {}),
      RequestBody.create(id: 2, type: 'system', action: 'info',actionParams: {}),
      RequestBody.create(id: 3, type: 'luci', action: 'getCPUUsage',actionParams: {}),
      RequestBody.create(id: 4, type: 'luci', action: 'getOnlineUsers',actionParams: {}),
      RequestBody.create(id: 5, type: 'file', action: 'read',actionParams: {'path': '/proc/sys/net/netfilter/nf_conntrack_count'}),
      RequestBody.create(id: 6, type: 'file', action: 'read',actionParams: {'path': '/proc/sys/net/netfilter/nf_conntrack_max'}),
      RequestBody.create(id: 7, type: 'network.interface', action: 'dump',actionParams: {}),
      RequestBody.create(id: 8, type: 'luci', action: 'getTempInfo',actionParams: {}),
      RequestBody.create(id: 9, type: 'luci', action: 'getMountPoints',actionParams: {}),
    ];

    var result =  await _openWrtApiClient.callApi(requestBodyPack);
    return Right(result);
  }
}





