import 'package:fpdart/fpdart.dart';
import '../../../core/error/failures.dart';

/// Type: 返回的数据类型
/// Params: 传入的参数类型
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}