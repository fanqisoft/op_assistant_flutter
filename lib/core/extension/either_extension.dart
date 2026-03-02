import 'package:fpdart/fpdart.dart';

// 给 L 增加 extends Object
extension EitherToAsync<L extends Object, R> on Future<Either<L, R>> {
  /// 将 Either 直接转换为 Riverpod 能够理解的值或抛出异常
  Future<R> unwrap() async {
    final result = await this;
    return result.fold(
          (l) => throw l, // 这里的 l 会变成 AsyncError 里的 error
          (r) => r,
    );
  }
}