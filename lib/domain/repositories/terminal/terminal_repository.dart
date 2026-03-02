import 'package:fpdart/fpdart.dart';

import '../../../core/error/failures.dart';
import '../../entities/terminal/wireless_device_entity.dart';

abstract class TerminalRepository {
  Future<Either<Failure, Map<String,dynamic>>> getWirelessDevices();

  Future<Either<Failure, List<dynamic>>> getClientsByInterfaces(List<String> ifnames);

  Future<Either<Failure, List<dynamic>>> getClientsByInterface(String ifname);

  Future<Either<Failure, Map<String,dynamic>>> getDHCPLeases();

  Future<Either<Failure, List<dynamic>>> getWirelessDevicesAndDHCPLeases();

  Future<Either<Failure, void>> kickClient(WirelessDeviceEntity device);
}