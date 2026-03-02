// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'terminal_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TerminalNotifier)
final terminalProvider = TerminalNotifierProvider._();

final class TerminalNotifierProvider
    extends $AsyncNotifierProvider<TerminalNotifier, TerminalInfoEntity> {
  TerminalNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'terminalProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$terminalNotifierHash();

  @$internal
  @override
  TerminalNotifier create() => TerminalNotifier();
}

String _$terminalNotifierHash() => r'f0845a9974609b75626799baaa583297ff444234';

abstract class _$TerminalNotifier extends $AsyncNotifier<TerminalInfoEntity> {
  FutureOr<TerminalInfoEntity> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<TerminalInfoEntity>, TerminalInfoEntity>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<TerminalInfoEntity>, TerminalInfoEntity>,
              AsyncValue<TerminalInfoEntity>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(wirelessDevices)
final wirelessDevicesProvider = WirelessDevicesProvider._();

final class WirelessDevicesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<WirelessDeviceEntity>>,
          List<WirelessDeviceEntity>,
          FutureOr<List<WirelessDeviceEntity>>
        >
    with
        $FutureModifier<List<WirelessDeviceEntity>>,
        $FutureProvider<List<WirelessDeviceEntity>> {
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
  $FutureProviderElement<List<WirelessDeviceEntity>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<WirelessDeviceEntity>> create(Ref ref) {
    return wirelessDevices(ref);
  }
}

String _$wirelessDevicesHash() => r'6848b5d355c0424078770a03c8812da7e9e741de';

@ProviderFor(dhcpV4Leases)
final dhcpV4LeasesProvider = DhcpV4LeasesProvider._();

final class DhcpV4LeasesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<DhcpV4LeaseEntity>>,
          List<DhcpV4LeaseEntity>,
          FutureOr<List<DhcpV4LeaseEntity>>
        >
    with
        $FutureModifier<List<DhcpV4LeaseEntity>>,
        $FutureProvider<List<DhcpV4LeaseEntity>> {
  DhcpV4LeasesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dhcpV4LeasesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dhcpV4LeasesHash();

  @$internal
  @override
  $FutureProviderElement<List<DhcpV4LeaseEntity>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<DhcpV4LeaseEntity>> create(Ref ref) {
    return dhcpV4Leases(ref);
  }
}

String _$dhcpV4LeasesHash() => r'988bae35a80c532cc5e7f5f877d4a5294b3ebdbf';

@ProviderFor(dhcpV6Leases)
final dhcpV6LeasesProvider = DhcpV6LeasesProvider._();

final class DhcpV6LeasesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<DhcpV6LeaseEntity>>,
          List<DhcpV6LeaseEntity>,
          FutureOr<List<DhcpV6LeaseEntity>>
        >
    with
        $FutureModifier<List<DhcpV6LeaseEntity>>,
        $FutureProvider<List<DhcpV6LeaseEntity>> {
  DhcpV6LeasesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dhcpV6LeasesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dhcpV6LeasesHash();

  @$internal
  @override
  $FutureProviderElement<List<DhcpV6LeaseEntity>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<DhcpV6LeaseEntity>> create(Ref ref) {
    return dhcpV6Leases(ref);
  }
}

String _$dhcpV6LeasesHash() => r'86692d4ac6d4f184f1687b7e6dbd6460d8747eb3';
