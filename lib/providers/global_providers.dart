// global_providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:op_assistant/data/repositories/application/application_repository_impl.dart';
import 'package:op_assistant/data/repositories/application/plugin/plugin_nikki_repository_impl.dart';
import 'package:op_assistant/data/repositories/home/home_repository_impl.dart';
import 'package:op_assistant/data/repositories/statistics/statistics_repository_impl.dart';
import 'package:op_assistant/data/repositories/terminal/terminal_repository_impl.dart';
import 'package:op_assistant/domain/repositories/application/application_repository.dart';
import 'package:op_assistant/domain/repositories/application/plugin/plugin_nikki_repository.dart';
import 'package:op_assistant/domain/repositories/network/network_repository.dart';
import 'package:op_assistant/domain/repositories/terminal/terminal_repository.dart';
import 'package:op_assistant/domain/services/application/application_service.dart';
import 'package:op_assistant/domain/services/application/plugin/plugin_nikki_service.dart';
import 'package:op_assistant/domain/services/home/home_service.dart';
import 'package:op_assistant/domain/services/network/network_service.dart';
import 'package:op_assistant/domain/services/statistics/statistics_service.dart';
import 'package:op_assistant/domain/services/terminal/terminal_service.dart';
import 'package:op_assistant/domain/usecases/device/get_devices_usecase.dart';
import 'package:op_assistant/domain/usecases/device/get_selected_device_usecase.dart';
import 'package:op_assistant/domain/usecases/device/remove_device_usecase.dart';
import 'package:op_assistant/domain/usecases/device/save_selected_device_usecase.dart';
import 'package:op_assistant/domain/usecases/openwrt/get_system_info_usecase.dart';
import 'package:op_assistant/domain/usecases/openwrt/login_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../core/network/openwrt_api_client.dart';
import '../core/services/device_service.dart';
import '../core/services/selected_device_notifier.dart';
import '../data/repositories/core/device_repository_impl.dart';
import '../data/repositories/core/openwrt_repository_impl.dart';
import '../data/repositories/network/network_repository_impl.dart';
import '../data/services/localStorage.dart';
import '../domain/entities/core/device_model.dart';
import '../domain/repositories/core/device_repository.dart';
import '../domain/repositories/core/openwrt_repository.dart';
import '../domain/repositories/home/home_repository.dart';
import '../domain/repositories/statistics/statistics_repository.dart';
import '../domain/usecases/device/add_device_usecase.dart';

part 'global_providers.g.dart';

@riverpod
Future<LocalStorage> localStorage(Ref ref) async{
  final storage = LocalStorage();
  await storage.initPrefs();
  return storage;
}

@riverpod
Future<DeviceService> deviceService(Ref ref) async{
  final storage = await ref.watch(localStorageProvider.future);
  return DeviceService(
    localStorage: storage,
  );
}


@riverpod
Future<OpenWrtApiClient> openWrtApiClient(Ref ref) async{
  final deviceService = await ref.watch(deviceServiceProvider.future);
  return OpenWrtApiClient(
    deviceService: deviceService,
  );
}

// 在 provider 文件中直接定义实例化逻辑
@Riverpod(keepAlive: true)
Future<DeviceRepository> deviceRepository(Ref ref) async {
  final deviceService = await ref.watch(deviceServiceProvider.future);
  return DeviceRepositoryImpl(
    deviceService: deviceService,
    ref: ref,
  );
}

@Riverpod(keepAlive: true)
Future<OpenWrtRepository> openWrtRepository(Ref ref) async{
  final deviceService = await ref.watch(deviceServiceProvider.future);
  final openWrtApiClient = await ref.watch(openWrtApiClientProvider.future);
  return OpenWrtRepositoryImpl(
    openWrtApiClient: openWrtApiClient,
    deviceService: deviceService,
  );
}

@Riverpod(keepAlive: true)
Future<HomeRepository> homeRepository(Ref ref) async{
  final openWrtApiClient = await ref.watch(openWrtApiClientProvider.future);
  return HomeRepositoryImpl(
      openWrtApiClient: openWrtApiClient,
  );
}

@Riverpod(keepAlive: true)
Future<StatisticsRepository> statisticsRepository(Ref ref) async{
  final openWrtApiClient = await ref.watch(openWrtApiClientProvider.future);
  return StatisticsRepositoryImpl(
      openWrtApiClient: openWrtApiClient,
  );
}

@Riverpod(keepAlive: true)
Future<TerminalRepository> terminalRepository(Ref ref) async{
  final openWrtApiClient = await ref.watch(openWrtApiClientProvider.future);
  return TerminalRepositoryImpl(
      openWrtApiClient: openWrtApiClient,
  );
}

@Riverpod(keepAlive: true)
Future<NetworkRepository> networkRepository(Ref ref) async{
  final openWrtApiClient = await ref.watch(openWrtApiClientProvider.future);
  return NetworkRepositoryImpl(
    openWrtApiClient: openWrtApiClient,
  );
}

@Riverpod(keepAlive: true)
Future<ApplicationRepository> applicationRepository(Ref ref) async {
  final openWrtApiClient = await ref.watch(openWrtApiClientProvider.future);
  return ApplicationRepositoryImpl(
    openWrtApiClient: openWrtApiClient,
  );
}


@Riverpod(keepAlive: true)
Future<PluginNikkiRepository> pluginNikkiRepository(Ref ref) async {
  final openWrtApiClient = await ref.watch(openWrtApiClientProvider.future);
  return PluginNikkiRepositoryImpl(
    openWrtApiClient: openWrtApiClient,
  );
}

@Riverpod(keepAlive: true)
Future<HomeService> homeService(Ref ref) async{
  final homeRepository = await ref.watch(homeRepositoryProvider.future);
  return HomeService(
      homeRepository: homeRepository,
  );
}

@Riverpod(keepAlive: true)
Future<StatisticsService> statisticsService(Ref ref)async{
  final statisticsRepository = await ref.watch(statisticsRepositoryProvider.future);
  final openWrtRepository = await ref.watch(openWrtRepositoryProvider.future);
  return StatisticsService(
      openWrtRepository: openWrtRepository,
      statisticsRepository: statisticsRepository
  );
}

@Riverpod(keepAlive: true)
Future<TerminalService> terminalService(Ref ref)async{
  final terminalRepository = await ref.watch(terminalRepositoryProvider.future);
  return TerminalService(
      terminalRepository: terminalRepository,
  );
}

@Riverpod(keepAlive: true)
Future<NetworkService> networkService(Ref ref)async{
  final networkRepository = await ref.watch(networkRepositoryProvider.future);
  return NetworkService(
    networkRepository: networkRepository,
  );
}

@Riverpod(keepAlive: true)
Future<ApplicationService> applicationService(Ref ref)async{
  final applicationRepository = await ref.watch(applicationRepositoryProvider.future);
  final openWrtRepository = await ref.watch(openWrtRepositoryProvider.future);
  return ApplicationService(
      openWrtRepository: openWrtRepository,
      applicationRepository: applicationRepository
  );
}

@Riverpod(keepAlive: true)
Future<PluginNikkiService> pluginNikkiService(Ref ref)async{
  final nikkiRepository = await ref.watch(pluginNikkiRepositoryProvider.future);
  return PluginNikkiService(
      nikkiRepository: nikkiRepository
  );
}


@Riverpod(keepAlive: true)
Future<AddDeviceUseCase> addDeviceUseCase(Ref ref) async{
  final deviceRepository = await ref.watch(deviceRepositoryProvider.future);
  return AddDeviceUseCase(
    repository: deviceRepository,
  );
}

@Riverpod(keepAlive: true)
Future<GetSelectedDeviceUsecase> getSelectedDeviceUsecase(Ref ref)async{
  final deviceRepository = await ref.watch(deviceRepositoryProvider.future);
  return GetSelectedDeviceUsecase(
      deviceRepository: deviceRepository,
  );
}


@Riverpod(keepAlive: true)
Future<SaveSelectedDeviceUsecase> saveSelectedDeviceUsecase(Ref ref)async{
  final deviceRepository = await ref.watch(deviceRepositoryProvider.future);
  return SaveSelectedDeviceUsecase(
      repository: deviceRepository,
  );
}

@Riverpod(keepAlive: true)
Future<RemoveDeviceUseCase> removeDeviceUseCase(Ref ref) async{
  final deviceRepository = await ref.watch(deviceRepositoryProvider.future);
  return RemoveDeviceUseCase(
    repository: deviceRepository,
  );
}

@Riverpod(keepAlive: true)
Future<GetDevicesUseCase> getDevicesUseCase(Ref ref)async{
  final deviceRepository = await ref.watch(deviceRepositoryProvider.future);
  return GetDevicesUseCase(
    deviceRepository: deviceRepository,
  );
}

@Riverpod(keepAlive: true)
Future<GetSystemInfoUseCase> getSystemInfoUseCase(Ref ref)async{
  final openWrtRepository = await ref.watch(openWrtRepositoryProvider.future);
  return GetSystemInfoUseCase(
      openWrtRepository: openWrtRepository,
  );
}

@Riverpod(keepAlive: true)
Future<LoginUseCase> loginUseCase(Ref ref)async{
  final openWrtRepository = await ref.watch(openWrtRepositoryProvider.future);
  return LoginUseCase(
    openWrtRepository: openWrtRepository,
  );
}