import 'package:fpdart/fpdart.dart';
import '../../../core/error/failures.dart';

abstract class HomeRepository {
  Future<Either<Failure, List<dynamic>>> getOverviewInfo();
}