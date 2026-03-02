// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selected_device_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SelectedDeviceNotifier)
final selectedDeviceProvider = SelectedDeviceNotifierProvider._();

final class SelectedDeviceNotifierProvider
    extends $NotifierProvider<SelectedDeviceNotifier, DeviceModel?> {
  SelectedDeviceNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedDeviceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedDeviceNotifierHash();

  @$internal
  @override
  SelectedDeviceNotifier create() => SelectedDeviceNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeviceModel? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeviceModel?>(value),
    );
  }
}

String _$selectedDeviceNotifierHash() =>
    r'8aee407a5d3665ca6071d16981b2c8ccf502a477';

abstract class _$SelectedDeviceNotifier extends $Notifier<DeviceModel?> {
  DeviceModel? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<DeviceModel?, DeviceModel?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DeviceModel?, DeviceModel?>,
              DeviceModel?,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
