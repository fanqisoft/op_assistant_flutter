import 'package:op_assistant/providers/global_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/extension/either_extension.dart';
import '../../domain/entities/main/overview_info_entity.dart';
import 'device_notifier.dart';

part 'overview_notifier.g.dart';

@riverpod
class OverviewNotifier extends _$OverviewNotifier {
  @override
  FutureOr<OverviewInfoEntity> build() async {
    // 1. 监听当前选中的设备
    final deviceState = await ref.watch(deviceProvider.future).then((value) => value);
    final selectedDevice = deviceState?.selectedDevice;

    if (selectedDevice == null) {
      throw Exception("未选择设备");
    }
    final homeService = await ref.read(homeServiceProvider.future);
    return await homeService.getOverviewInfo().unwrap();
  }

  // 提供手动刷新的方法
  Future<void> refresh() async {
    // state = const AsyncLoading();
    // state = await AsyncValue.guard(() async => build());

    // try {
    //   final result = await build();
    //   state = AsyncData(result);
    // } catch (e, st) {
    //   state = AsyncError(e, st);
    // }

    // 让当前 Provider 失效，Riverpod 会自动重新调用 build()
    ref.invalidateSelf();
    // 等待新的 build 执行完毕
    await future;
  }
}