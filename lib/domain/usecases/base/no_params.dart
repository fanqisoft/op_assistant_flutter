import 'package:equatable/equatable.dart';

/// 如果某个 UseCase 不需要参数，使用这个类
class NoParams extends Equatable {
  @override
  List<Object?> get props => [];
}