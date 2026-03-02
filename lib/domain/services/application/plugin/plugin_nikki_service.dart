import 'package:fpdart/fpdart.dart';
import 'package:op_assistant/domain/entities/application/plugin/nikki_subscription_state.dart';
import 'package:op_assistant/domain/entities/application/plugin/nikki_version_entity.dart';
import 'package:op_assistant/domain/repositories/application/plugin/plugin_nikki_repository.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/extension/either_extension.dart';
import '../../../../utils/tools.dart';
import '../../../entities/application/plugin/exec_status_entity.dart';
import '../../../entities/application/plugin/nikki_subscription_entity.dart';

class PluginNikkiService {
  final PluginNikkiRepository _nikkiRepository;

  PluginNikkiService({required PluginNikkiRepository nikkiRepository}):
        _nikkiRepository = nikkiRepository;

  Future<Either<Failure, NikkiVersionEntity>> getVersionData() async{
    var versionData = await _nikkiRepository.getVersionData().unwrap();
    var temp = Tools.convertResponse(versionData[0]);
    return Right(NikkiVersionEntity(
      app: temp['app'],
      core: temp['core'],
    ));
  }

  Future<Either<Failure, ExecStatusEntity>> getExecStatus() async{
    var execStatusData = await _nikkiRepository.getExecStatus().unwrap();
    var temp = Tools.convertResponse(execStatusData[0])['nikki'];
    return Right(ExecStatusEntity(
      enabled: temp['enabled'],
      running: temp['running'],
      start: temp['start'],
      stop: temp['stop'],
    ));
  }

  Future<Either<Failure, NikkiSubscriptionState>> getSubscriptionData() async{
    var nikkiConfigData = await _nikkiRepository.getSubscriptionData().unwrap();
    var temp = Tools.convertResponse(nikkiConfigData[0])['values'] as Map<String,dynamic>;
    List<NikkiSubscriptionEntity> result = [];
    String currentSubscriptionName = '';
    for (var entry in temp.entries) {
      String key = entry.key;
      Map<String,dynamic> value = entry.value as Map<String,dynamic>;
      if(value['.type'] == 'subscription' || key == 'subscription'){
        result.add(NikkiSubscriptionEntity.fromMap(value));
      }
      if(key == 'config'){
        String profile = value['profile'].toString();
        currentSubscriptionName = profile.replaceAll('subscription:', '');
      }
    }
    return Right(NikkiSubscriptionState(subscriptions: result, currentSubscriptionName: currentSubscriptionName));
  }


  Future<Either<Failure, void>> setProgramStatus(bool status) async {
    await _nikkiRepository.setProgramStatus(status).unwrap();
    return Right(null);
  }

  Future<Either<Failure, void>> setSubscriptionConfig(String subscriptionName) async {
    await _nikkiRepository.setSubscriptionConfig(subscriptionName).unwrap();
    return Right(null);
  }
}