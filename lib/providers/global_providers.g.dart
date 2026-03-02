// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'global_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(localStorage)
final localStorageProvider = LocalStorageProvider._();

final class LocalStorageProvider
    extends
        $FunctionalProvider<
          AsyncValue<LocalStorage>,
          LocalStorage,
          FutureOr<LocalStorage>
        >
    with $FutureModifier<LocalStorage>, $FutureProvider<LocalStorage> {
  LocalStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localStorageProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localStorageHash();

  @$internal
  @override
  $FutureProviderElement<LocalStorage> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<LocalStorage> create(Ref ref) {
    return localStorage(ref);
  }
}

String _$localStorageHash() => r'e7a523ddc4dc331d8c4b4540986f4a9a56c7a557';

@ProviderFor(deviceService)
final deviceServiceProvider = DeviceServiceProvider._();

final class DeviceServiceProvider
    extends
        $FunctionalProvider<
          AsyncValue<DeviceService>,
          DeviceService,
          FutureOr<DeviceService>
        >
    with $FutureModifier<DeviceService>, $FutureProvider<DeviceService> {
  DeviceServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deviceServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deviceServiceHash();

  @$internal
  @override
  $FutureProviderElement<DeviceService> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DeviceService> create(Ref ref) {
    return deviceService(ref);
  }
}

String _$deviceServiceHash() => r'dae6e88aa80dbc2ac5ef91cec7a02f51aba92fad';

@ProviderFor(openWrtApiClient)
final openWrtApiClientProvider = OpenWrtApiClientProvider._();

final class OpenWrtApiClientProvider
    extends
        $FunctionalProvider<
          AsyncValue<OpenWrtApiClient>,
          OpenWrtApiClient,
          FutureOr<OpenWrtApiClient>
        >
    with $FutureModifier<OpenWrtApiClient>, $FutureProvider<OpenWrtApiClient> {
  OpenWrtApiClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'openWrtApiClientProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$openWrtApiClientHash();

  @$internal
  @override
  $FutureProviderElement<OpenWrtApiClient> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<OpenWrtApiClient> create(Ref ref) {
    return openWrtApiClient(ref);
  }
}

String _$openWrtApiClientHash() => r'c36f60afb3d219b0afa6054d5bf92626b2c87077';

@ProviderFor(deviceRepository)
final deviceRepositoryProvider = DeviceRepositoryProvider._();

final class DeviceRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<DeviceRepository>,
          DeviceRepository,
          FutureOr<DeviceRepository>
        >
    with $FutureModifier<DeviceRepository>, $FutureProvider<DeviceRepository> {
  DeviceRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deviceRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deviceRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<DeviceRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DeviceRepository> create(Ref ref) {
    return deviceRepository(ref);
  }
}

String _$deviceRepositoryHash() => r'67b7793b25214aac5d98c1fefb2e84887ff4ad3a';

@ProviderFor(openWrtRepository)
final openWrtRepositoryProvider = OpenWrtRepositoryProvider._();

final class OpenWrtRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<OpenWrtRepository>,
          OpenWrtRepository,
          FutureOr<OpenWrtRepository>
        >
    with
        $FutureModifier<OpenWrtRepository>,
        $FutureProvider<OpenWrtRepository> {
  OpenWrtRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'openWrtRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$openWrtRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<OpenWrtRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<OpenWrtRepository> create(Ref ref) {
    return openWrtRepository(ref);
  }
}

String _$openWrtRepositoryHash() => r'531b152913246a7d5c39191ad88fb57eaab4109c';

@ProviderFor(homeRepository)
final homeRepositoryProvider = HomeRepositoryProvider._();

final class HomeRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<HomeRepository>,
          HomeRepository,
          FutureOr<HomeRepository>
        >
    with $FutureModifier<HomeRepository>, $FutureProvider<HomeRepository> {
  HomeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<HomeRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<HomeRepository> create(Ref ref) {
    return homeRepository(ref);
  }
}

String _$homeRepositoryHash() => r'c65dbb3363f2e0f17be8c95ed577367c24c949af';

@ProviderFor(statisticsRepository)
final statisticsRepositoryProvider = StatisticsRepositoryProvider._();

final class StatisticsRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<StatisticsRepository>,
          StatisticsRepository,
          FutureOr<StatisticsRepository>
        >
    with
        $FutureModifier<StatisticsRepository>,
        $FutureProvider<StatisticsRepository> {
  StatisticsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'statisticsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$statisticsRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<StatisticsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<StatisticsRepository> create(Ref ref) {
    return statisticsRepository(ref);
  }
}

String _$statisticsRepositoryHash() =>
    r'0272f8aa85a5f8995ebb612ce66c697ee98e95a6';

@ProviderFor(terminalRepository)
final terminalRepositoryProvider = TerminalRepositoryProvider._();

final class TerminalRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<TerminalRepository>,
          TerminalRepository,
          FutureOr<TerminalRepository>
        >
    with
        $FutureModifier<TerminalRepository>,
        $FutureProvider<TerminalRepository> {
  TerminalRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'terminalRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$terminalRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<TerminalRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<TerminalRepository> create(Ref ref) {
    return terminalRepository(ref);
  }
}

String _$terminalRepositoryHash() =>
    r'298f1ba14afa4a2ddbc7a636f1978b73cd0c1a5a';

@ProviderFor(networkRepository)
final networkRepositoryProvider = NetworkRepositoryProvider._();

final class NetworkRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<NetworkRepository>,
          NetworkRepository,
          FutureOr<NetworkRepository>
        >
    with
        $FutureModifier<NetworkRepository>,
        $FutureProvider<NetworkRepository> {
  NetworkRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'networkRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$networkRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<NetworkRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<NetworkRepository> create(Ref ref) {
    return networkRepository(ref);
  }
}

String _$networkRepositoryHash() => r'e8a51898564bd16feb189c3d2241f8233f4241e1';

@ProviderFor(applicationRepository)
final applicationRepositoryProvider = ApplicationRepositoryProvider._();

final class ApplicationRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<ApplicationRepository>,
          ApplicationRepository,
          FutureOr<ApplicationRepository>
        >
    with
        $FutureModifier<ApplicationRepository>,
        $FutureProvider<ApplicationRepository> {
  ApplicationRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'applicationRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$applicationRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<ApplicationRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ApplicationRepository> create(Ref ref) {
    return applicationRepository(ref);
  }
}

String _$applicationRepositoryHash() =>
    r'f9a03c5d8166cb34b7b498183762af48dcf8ba9f';

@ProviderFor(pluginNikkiRepository)
final pluginNikkiRepositoryProvider = PluginNikkiRepositoryProvider._();

final class PluginNikkiRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<PluginNikkiRepository>,
          PluginNikkiRepository,
          FutureOr<PluginNikkiRepository>
        >
    with
        $FutureModifier<PluginNikkiRepository>,
        $FutureProvider<PluginNikkiRepository> {
  PluginNikkiRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pluginNikkiRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pluginNikkiRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<PluginNikkiRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PluginNikkiRepository> create(Ref ref) {
    return pluginNikkiRepository(ref);
  }
}

String _$pluginNikkiRepositoryHash() =>
    r'50ffb80db4051dfa1b0f0c4897e798bcf8362c09';

@ProviderFor(homeService)
final homeServiceProvider = HomeServiceProvider._();

final class HomeServiceProvider
    extends
        $FunctionalProvider<
          AsyncValue<HomeService>,
          HomeService,
          FutureOr<HomeService>
        >
    with $FutureModifier<HomeService>, $FutureProvider<HomeService> {
  HomeServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeServiceHash();

  @$internal
  @override
  $FutureProviderElement<HomeService> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<HomeService> create(Ref ref) {
    return homeService(ref);
  }
}

String _$homeServiceHash() => r'81f12dd48b59fe323a75fcb8d60a00f72975d4e8';

@ProviderFor(statisticsService)
final statisticsServiceProvider = StatisticsServiceProvider._();

final class StatisticsServiceProvider
    extends
        $FunctionalProvider<
          AsyncValue<StatisticsService>,
          StatisticsService,
          FutureOr<StatisticsService>
        >
    with
        $FutureModifier<StatisticsService>,
        $FutureProvider<StatisticsService> {
  StatisticsServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'statisticsServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$statisticsServiceHash();

  @$internal
  @override
  $FutureProviderElement<StatisticsService> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<StatisticsService> create(Ref ref) {
    return statisticsService(ref);
  }
}

String _$statisticsServiceHash() => r'f3216a5f4d6a418191d5a8576c98fab36fbd47c4';

@ProviderFor(terminalService)
final terminalServiceProvider = TerminalServiceProvider._();

final class TerminalServiceProvider
    extends
        $FunctionalProvider<
          AsyncValue<TerminalService>,
          TerminalService,
          FutureOr<TerminalService>
        >
    with $FutureModifier<TerminalService>, $FutureProvider<TerminalService> {
  TerminalServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'terminalServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$terminalServiceHash();

  @$internal
  @override
  $FutureProviderElement<TerminalService> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<TerminalService> create(Ref ref) {
    return terminalService(ref);
  }
}

String _$terminalServiceHash() => r'74ac993312a20b2f4e1a921db6f4e930311d4788';

@ProviderFor(networkService)
final networkServiceProvider = NetworkServiceProvider._();

final class NetworkServiceProvider
    extends
        $FunctionalProvider<
          AsyncValue<NetworkService>,
          NetworkService,
          FutureOr<NetworkService>
        >
    with $FutureModifier<NetworkService>, $FutureProvider<NetworkService> {
  NetworkServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'networkServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$networkServiceHash();

  @$internal
  @override
  $FutureProviderElement<NetworkService> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<NetworkService> create(Ref ref) {
    return networkService(ref);
  }
}

String _$networkServiceHash() => r'9c41d353f7265862a992eb527b0f2f7f41166b72';

@ProviderFor(applicationService)
final applicationServiceProvider = ApplicationServiceProvider._();

final class ApplicationServiceProvider
    extends
        $FunctionalProvider<
          AsyncValue<ApplicationService>,
          ApplicationService,
          FutureOr<ApplicationService>
        >
    with
        $FutureModifier<ApplicationService>,
        $FutureProvider<ApplicationService> {
  ApplicationServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'applicationServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$applicationServiceHash();

  @$internal
  @override
  $FutureProviderElement<ApplicationService> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ApplicationService> create(Ref ref) {
    return applicationService(ref);
  }
}

String _$applicationServiceHash() =>
    r'804f72579bc13c95a0f528dc404681b96ff25f05';

@ProviderFor(pluginNikkiService)
final pluginNikkiServiceProvider = PluginNikkiServiceProvider._();

final class PluginNikkiServiceProvider
    extends
        $FunctionalProvider<
          AsyncValue<PluginNikkiService>,
          PluginNikkiService,
          FutureOr<PluginNikkiService>
        >
    with
        $FutureModifier<PluginNikkiService>,
        $FutureProvider<PluginNikkiService> {
  PluginNikkiServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pluginNikkiServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pluginNikkiServiceHash();

  @$internal
  @override
  $FutureProviderElement<PluginNikkiService> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PluginNikkiService> create(Ref ref) {
    return pluginNikkiService(ref);
  }
}

String _$pluginNikkiServiceHash() =>
    r'86032149bc8cdff141840ca8cbf33773e344594a';

@ProviderFor(addDeviceUseCase)
final addDeviceUseCaseProvider = AddDeviceUseCaseProvider._();

final class AddDeviceUseCaseProvider
    extends
        $FunctionalProvider<
          AsyncValue<AddDeviceUseCase>,
          AddDeviceUseCase,
          FutureOr<AddDeviceUseCase>
        >
    with $FutureModifier<AddDeviceUseCase>, $FutureProvider<AddDeviceUseCase> {
  AddDeviceUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'addDeviceUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$addDeviceUseCaseHash();

  @$internal
  @override
  $FutureProviderElement<AddDeviceUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AddDeviceUseCase> create(Ref ref) {
    return addDeviceUseCase(ref);
  }
}

String _$addDeviceUseCaseHash() => r'e8e31e8b7f1bddec835135680a87506694155c27';

@ProviderFor(getSelectedDeviceUsecase)
final getSelectedDeviceUsecaseProvider = GetSelectedDeviceUsecaseProvider._();

final class GetSelectedDeviceUsecaseProvider
    extends
        $FunctionalProvider<
          AsyncValue<GetSelectedDeviceUsecase>,
          GetSelectedDeviceUsecase,
          FutureOr<GetSelectedDeviceUsecase>
        >
    with
        $FutureModifier<GetSelectedDeviceUsecase>,
        $FutureProvider<GetSelectedDeviceUsecase> {
  GetSelectedDeviceUsecaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getSelectedDeviceUsecaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getSelectedDeviceUsecaseHash();

  @$internal
  @override
  $FutureProviderElement<GetSelectedDeviceUsecase> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<GetSelectedDeviceUsecase> create(Ref ref) {
    return getSelectedDeviceUsecase(ref);
  }
}

String _$getSelectedDeviceUsecaseHash() =>
    r'ec0bf49199f8b14b356d78a4f346ea54e7560d9c';

@ProviderFor(saveSelectedDeviceUsecase)
final saveSelectedDeviceUsecaseProvider = SaveSelectedDeviceUsecaseProvider._();

final class SaveSelectedDeviceUsecaseProvider
    extends
        $FunctionalProvider<
          AsyncValue<SaveSelectedDeviceUsecase>,
          SaveSelectedDeviceUsecase,
          FutureOr<SaveSelectedDeviceUsecase>
        >
    with
        $FutureModifier<SaveSelectedDeviceUsecase>,
        $FutureProvider<SaveSelectedDeviceUsecase> {
  SaveSelectedDeviceUsecaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saveSelectedDeviceUsecaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saveSelectedDeviceUsecaseHash();

  @$internal
  @override
  $FutureProviderElement<SaveSelectedDeviceUsecase> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SaveSelectedDeviceUsecase> create(Ref ref) {
    return saveSelectedDeviceUsecase(ref);
  }
}

String _$saveSelectedDeviceUsecaseHash() =>
    r'6b10ee10798840f0571ad53ceac72d66ad4410e0';

@ProviderFor(removeDeviceUseCase)
final removeDeviceUseCaseProvider = RemoveDeviceUseCaseProvider._();

final class RemoveDeviceUseCaseProvider
    extends
        $FunctionalProvider<
          AsyncValue<RemoveDeviceUseCase>,
          RemoveDeviceUseCase,
          FutureOr<RemoveDeviceUseCase>
        >
    with
        $FutureModifier<RemoveDeviceUseCase>,
        $FutureProvider<RemoveDeviceUseCase> {
  RemoveDeviceUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'removeDeviceUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$removeDeviceUseCaseHash();

  @$internal
  @override
  $FutureProviderElement<RemoveDeviceUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<RemoveDeviceUseCase> create(Ref ref) {
    return removeDeviceUseCase(ref);
  }
}

String _$removeDeviceUseCaseHash() =>
    r'7d5ce1cadf1d310821b21061fdd81d008d660996';

@ProviderFor(getDevicesUseCase)
final getDevicesUseCaseProvider = GetDevicesUseCaseProvider._();

final class GetDevicesUseCaseProvider
    extends
        $FunctionalProvider<
          AsyncValue<GetDevicesUseCase>,
          GetDevicesUseCase,
          FutureOr<GetDevicesUseCase>
        >
    with
        $FutureModifier<GetDevicesUseCase>,
        $FutureProvider<GetDevicesUseCase> {
  GetDevicesUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getDevicesUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getDevicesUseCaseHash();

  @$internal
  @override
  $FutureProviderElement<GetDevicesUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<GetDevicesUseCase> create(Ref ref) {
    return getDevicesUseCase(ref);
  }
}

String _$getDevicesUseCaseHash() => r'c25a8a4282d59a7c5e57c3433439a243e98e4e57';

@ProviderFor(getSystemInfoUseCase)
final getSystemInfoUseCaseProvider = GetSystemInfoUseCaseProvider._();

final class GetSystemInfoUseCaseProvider
    extends
        $FunctionalProvider<
          AsyncValue<GetSystemInfoUseCase>,
          GetSystemInfoUseCase,
          FutureOr<GetSystemInfoUseCase>
        >
    with
        $FutureModifier<GetSystemInfoUseCase>,
        $FutureProvider<GetSystemInfoUseCase> {
  GetSystemInfoUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getSystemInfoUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getSystemInfoUseCaseHash();

  @$internal
  @override
  $FutureProviderElement<GetSystemInfoUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<GetSystemInfoUseCase> create(Ref ref) {
    return getSystemInfoUseCase(ref);
  }
}

String _$getSystemInfoUseCaseHash() =>
    r'932eec8cc9c3ae6e8b28ce80222d31e4cb9eb709';

@ProviderFor(loginUseCase)
final loginUseCaseProvider = LoginUseCaseProvider._();

final class LoginUseCaseProvider
    extends
        $FunctionalProvider<
          AsyncValue<LoginUseCase>,
          LoginUseCase,
          FutureOr<LoginUseCase>
        >
    with $FutureModifier<LoginUseCase>, $FutureProvider<LoginUseCase> {
  LoginUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loginUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loginUseCaseHash();

  @$internal
  @override
  $FutureProviderElement<LoginUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<LoginUseCase> create(Ref ref) {
    return loginUseCase(ref);
  }
}

String _$loginUseCaseHash() => r'2730158eb0f7ed35a9f595eecf2e3f5677fccc3a';
