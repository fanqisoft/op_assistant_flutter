// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'overview_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(OverviewNotifier)
final overviewProvider = OverviewNotifierProvider._();

final class OverviewNotifierProvider
    extends $AsyncNotifierProvider<OverviewNotifier, OverviewInfoEntity> {
  OverviewNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'overviewProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$overviewNotifierHash();

  @$internal
  @override
  OverviewNotifier create() => OverviewNotifier();
}

String _$overviewNotifierHash() => r'951ddc6111f1d78af503b277c9268c8eef467dec';

abstract class _$OverviewNotifier extends $AsyncNotifier<OverviewInfoEntity> {
  FutureOr<OverviewInfoEntity> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<OverviewInfoEntity>, OverviewInfoEntity>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<OverviewInfoEntity>, OverviewInfoEntity>,
              AsyncValue<OverviewInfoEntity>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
