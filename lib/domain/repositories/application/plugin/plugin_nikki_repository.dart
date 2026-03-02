import 'package:fpdart/fpdart.dart';

import '../../../../core/error/failures.dart';

abstract class PluginNikkiRepository {
  Future<Either<Failure, List<dynamic>>> getVersionData();

  Future<Either<Failure, List<dynamic>>> getSubscriptionData();

  Future<Either<Failure, List<dynamic>>> getExecStatus();

  Future<Either<Failure, void>> setProgramStatus(bool status);

  Future<Either<Failure, void>> setSubscriptionConfig(String subscriptionName);
}