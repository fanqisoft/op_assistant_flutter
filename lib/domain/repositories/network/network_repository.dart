import 'package:fpdart/fpdart.dart';

import '../../../core/error/failures.dart';

abstract class NetworkRepository {
  Future<Either<Failure, List<dynamic>>> getNetworkInfo();

  Future<Either<Failure, List<dynamic>>> getNetworksAndDeviceGroupsInfo();

  Future<Either<Failure, List<dynamic>>> getWirelessDevicesInfo();
}