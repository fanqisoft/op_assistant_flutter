import 'package:fpdart/fpdart.dart';

import '../../../core/error/failures.dart';

abstract class StatisticsRepository {
  Future<Either<Failure, List<dynamic>>> getRealtimeStats(String mode,String? device);
}