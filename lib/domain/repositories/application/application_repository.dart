import 'package:fpdart/fpdart.dart';

import '../../../core/error/failures.dart';

abstract class ApplicationRepository {

  Future<Either<Failure, List<dynamic>>> getRouteTableData();

  Future<Either<Failure, List<dynamic>>> getProcessList();

  Future<Either<Failure, List<dynamic>>> getStartupList();
}