// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'network_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NetworkNotifier)
final networkProvider = NetworkNotifierProvider._();

final class NetworkNotifierProvider
    extends $AsyncNotifierProvider<NetworkNotifier, NetworkInfoEntity> {
  NetworkNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'networkProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$networkNotifierHash();

  @$internal
  @override
  NetworkNotifier create() => NetworkNotifier();
}

String _$networkNotifierHash() => r'82403f7e3b87945c421fb7ee2f64b698597dc326';

abstract class _$NetworkNotifier extends $AsyncNotifier<NetworkInfoEntity> {
  FutureOr<NetworkInfoEntity> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<NetworkInfoEntity>, NetworkInfoEntity>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NetworkInfoEntity>, NetworkInfoEntity>,
              AsyncValue<NetworkInfoEntity>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(networkList)
final networkListProvider = NetworkListProvider._();

final class NetworkListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<NetworkInterfaceEntity>>,
          List<NetworkInterfaceEntity>,
          FutureOr<List<NetworkInterfaceEntity>>
        >
    with
        $FutureModifier<List<NetworkInterfaceEntity>>,
        $FutureProvider<List<NetworkInterfaceEntity>> {
  NetworkListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'networkListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$networkListHash();

  @$internal
  @override
  $FutureProviderElement<List<NetworkInterfaceEntity>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<NetworkInterfaceEntity>> create(Ref ref) {
    return networkList(ref);
  }
}

String _$networkListHash() => r'3033ed54b5094565bc183186a17d0aa2ccbe8334';

@ProviderFor(deviceGroupList)
final deviceGroupListProvider = DeviceGroupListProvider._();

final class DeviceGroupListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<DeviceGroupEntity>>,
          List<DeviceGroupEntity>,
          FutureOr<List<DeviceGroupEntity>>
        >
    with
        $FutureModifier<List<DeviceGroupEntity>>,
        $FutureProvider<List<DeviceGroupEntity>> {
  DeviceGroupListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deviceGroupListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deviceGroupListHash();

  @$internal
  @override
  $FutureProviderElement<List<DeviceGroupEntity>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<DeviceGroupEntity>> create(Ref ref) {
    return deviceGroupList(ref);
  }
}

String _$deviceGroupListHash() => r'309b5bc7d3f955a541b059c37261ef861b1247f7';

@ProviderFor(wirelessDevices)
final wirelessDevicesProvider = WirelessDevicesProvider._();

final class WirelessDevicesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<WirelessRadioEntity>>,
          List<WirelessRadioEntity>,
          FutureOr<List<WirelessRadioEntity>>
        >
    with
        $FutureModifier<List<WirelessRadioEntity>>,
        $FutureProvider<List<WirelessRadioEntity>> {
  WirelessDevicesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'wirelessDevicesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$wirelessDevicesHash();

  @$internal
  @override
  $FutureProviderElement<List<WirelessRadioEntity>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<WirelessRadioEntity>> create(Ref ref) {
    return wirelessDevices(ref);
  }
}

String _$wirelessDevicesHash() => r'91e73ea9163bff107571bb3a05aef89a1c7076e4';
