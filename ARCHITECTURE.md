# Flutter 项目分层架构说明

## 📁 项目结构

本项目采用 **Clean Architecture + MVVM** 分层架构，确保代码的可维护性、可测试性和可扩展性。

```
lib/
├── core/                          # 核心层（跨层共享）
│   ├── constants/                 # 常量定义
│   │   ├── api_constants.dart     # API 相关常量
│   │   └── app_constants.dart     # 应用常量
│   ├── error/                     # 错误处理
│   │   ├── exceptions.dart        # 异常类（数据层使用）
│   │   └── failures.dart          # 失败类（领域层使用）
│   ├── network/                   # 网络工具
│   │   └── network_info.dart      # 网络状态检查
│   └── usecases/                  # 用例基类
│       └── usecase.dart           # UseCase 抽象类
│
├── domain/                        # 领域层（业务逻辑）
│   ├── entities/                  # 实体类（纯业务对象）
│   │   ├── device_entity.dart
│   │   ├── system_info_entity.dart
│   │   └── network_interface_entity.dart
│   ├── repositories/              # 仓库接口（抽象）
│   │   ├── device_repository.dart
│   │   └── openwrt_repository.dart
│   └── usecases/                  # 用例（业务逻辑）
│       ├── device/
│       │   ├── get_devices_usecase.dart
│       │   └── add_device_usecase.dart
│       └── openwrt/
│           ├── login_usecase.dart
│           └── get_system_info_usecase.dart
│
├── data/                          # 数据层（数据访问）
│   ├── models/                    # 数据模型（继承自 Entity）
│   │   ├── device_model.dart
│   │   └── system_info_model.dart
│   ├── datasources/               # 数据源
│   │   ├── local/                 # 本地数据源
│   │   │   └── device_local_datasource.dart
│   │   └── remote/                # 远程数据源
│   │       └── openwrt_remote_datasource.dart
│   └── repositories/              # 仓库实现
│       ├── device_repository_impl.dart
│       └── openwrt_repository_impl.dart
│
├── presentation/                  # 表现层（UI）
│   ├── providers/                 # 状态管理（Provider）
│   │   └── device_list_provider.dart
│   ├── screens/                   # 页面
│   └── widgets/                   # 组件
│
└── injection_container.dart       # 依赖注入配置

```

## 🏗️ 架构层次说明

### 1. Core Layer（核心层）
- **职责**：提供跨层共享的工具和基础设施
- **包含**：
  - 常量定义
  - 错误处理基类
  - 网络工具
  - UseCase 基类
- **依赖**：不依赖其他层

### 2. Domain Layer（领域层）
- **职责**：定义业务逻辑和业务规则
- **包含**：
  - **Entities**：纯业务对象，不包含任何框架依赖
  - **Repositories**：仓库接口（抽象），定义数据操作契约
  - **UseCases**：用例，封装单一业务操作
- **依赖**：只依赖 Core 层
- **特点**：完全独立，可单独测试

### 3. Data Layer（数据层）
- **职责**：实现数据的获取、存储和转换
- **包含**：
  - **Models**：数据模型，负责序列化/反序列化
  - **DataSources**：数据源（本地/远程）
  - **Repository Implementations**：仓库实现
- **依赖**：依赖 Domain 层和 Core 层
- **特点**：
  - 抛出 `Exception`
  - 将 `Exception` 转换为 `Failure` 返回给 Domain 层

### 4. Presentation Layer（表现层）
- **职责**：处理 UI 和用户交互
- **包含**：
  - **Providers**：状态管理（使用 Provider 或其他状态管理方案）
  - **Screens**：页面
  - **Widgets**：可复用组件
- **依赖**：依赖 Domain 层和 Core 层
- **特点**：
  - 通过 UseCase 调用业务逻辑
  - 不直接访问 Repository

## 🔄 数据流向

```
UI (Screen/Widget)
    ↓
Provider (State Management)
    ↓
UseCase (Business Logic)
    ↓
Repository Interface (Domain)
    ↓
Repository Implementation (Data)
    ↓
DataSource (Local/Remote)
```

## 📦 依赖关系

```
Presentation → Domain ← Data
       ↓         ↓       ↓
       └─────→ Core ←────┘
```

## 🎯 核心原则

### 1. 依赖倒置原则（DIP）
- 高层模块不依赖低层模块，都依赖抽象
- Domain 层定义接口，Data 层实现接口

### 2. 单一职责原则（SRP）
- 每个类只有一个职责
- UseCase 封装单一业务操作

### 3. 开闭原则（OCP）
- 对扩展开放，对修改关闭
- 通过接口和依赖注入实现

## 🔧 错误处理机制

### Exception vs Failure

- **Exception**（数据层）：
  ```dart
  class ServerException extends AppException {
    ServerException(super.message, [super.code]);
  }
  ```
  - 在 DataSource 中抛出
  - 表示具体的技术错误

- **Failure**（领域层）：
  ```dart
  class ServerFailure extends Failure {
    const ServerFailure(super.message);
  }
  ```
  - 在 Repository 中返回
  - 表示业务层面的失败
  - 使用 `Either<Failure, T>` 返回

### 错误转换流程

```dart
// DataSource 抛出 Exception
throw ServerException('API 调用失败');

// Repository 捕获并转换为 Failure
try {
  final data = await dataSource.getData();
  return Right(data);
} on ServerException catch (e) {
  return Left(ServerFailure(e.message));
}

// UseCase 传递 Failure
final result = await repository.getData();
return result; // Either<Failure, Data>

// Provider 处理结果
result.fold(
  (failure) => _handleError(failure.message),
  (data) => _handleSuccess(data),
);
```

## 🚀 使用示例

### 1. 创建新的 UseCase

```dart
// 1. 定义参数类
class GetDeviceByIdParams extends Equatable {
  final String deviceId;
  const GetDeviceByIdParams({required this.deviceId});
  @override
  List<Object?> get props => [deviceId];
}

// 2. 创建 UseCase
class GetDeviceByIdUseCase implements UseCase<DeviceEntity, GetDeviceByIdParams> {
  final DeviceRepository repository;
  
  GetDeviceByIdUseCase(this.repository);
  
  @override
  Future<Either<Failure, DeviceEntity>> call(GetDeviceByIdParams params) async {
    return await repository.getDeviceById(params.deviceId);
  }
}

// 3. 在依赖注入中注册
sl.registerLazySingleton(() => GetDeviceByIdUseCase(sl()));

// 4. 在 Provider 中使用
class DeviceDetailProvider extends ChangeNotifier {
  final GetDeviceByIdUseCase getDeviceByIdUseCase;
  
  Future<void> loadDevice(String id) async {
    final result = await getDeviceByIdUseCase(
      GetDeviceByIdParams(deviceId: id),
    );
    
    result.fold(
      (failure) => _handleError(failure),
      (device) => _handleSuccess(device),
    );
  }
}
```

### 2. 添加新的 Entity

```dart
// 1. 在 domain/entities/ 创建实体
class ClientEntity extends Equatable {
  final String macAddress;
  final String ipAddress;
  final String hostname;
  
  const ClientEntity({
    required this.macAddress,
    required this.ipAddress,
    required this.hostname,
  });
  
  @override
  List<Object?> get props => [macAddress, ipAddress, hostname];
}

// 2. 在 data/models/ 创建模型
class ClientModel extends ClientEntity {
  const ClientModel({
    required super.macAddress,
    required super.ipAddress,
    required super.hostname,
  });
  
  factory ClientModel.fromJson(Map<String, dynamic> json) {
    return ClientModel(
      macAddress: json['mac'] as String,
      ipAddress: json['ip'] as String,
      hostname: json['hostname'] as String,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'mac': macAddress,
      'ip': ipAddress,
      'hostname': hostname,
    };
  }
}
```

## 📝 迁移指南

### 从旧代码迁移到新架构

1. **识别业务逻辑**
   - 将 Provider 中的业务逻辑提取到 UseCase

2. **创建 Entity**
   - 将数据模型转换为 Entity（领域层）
   - 创建对应的 Model（数据层）

3. **定义 Repository 接口**
   - 在 domain/repositories/ 定义接口
   - 在 data/repositories/ 实现接口

4. **拆分数据源**
   - 本地数据源：SharedPreferences、数据库等
   - 远程数据源：API 调用

5. **创建 UseCase**
   - 每个业务操作创建一个 UseCase
   - 在 UseCase 中添加业务验证逻辑

6. **更新 Provider**
   - 注入 UseCase 而不是 Repository
   - 使用 UseCase 执行业务逻辑

7. **配置依赖注入**
   - 在 injection_container.dart 中注册所有依赖

## 🧪 测试策略

### 单元测试

```dart
// 测试 UseCase
test('should return device list from repository', () async {
  // Arrange
  when(mockRepository.getDevices())
      .thenAnswer((_) async => Right(tDeviceList));
  
  // Act
  final result = await useCase(NoParams());
  
  // Assert
  expect(result, Right(tDeviceList));
  verify(mockRepository.getDevices());
});
```

### Widget 测试

```dart
testWidgets('should display device list', (tester) async {
  // Arrange
  when(mockProvider.devices).thenReturn(tDeviceList);
  
  // Act
  await tester.pumpWidget(DeviceListScreen());
  
  // Assert
  expect(find.text('Device 1'), findsOneWidget);
});
```

## 📚 推荐依赖包

```yaml
dependencies:
  # 状态管理
  provider: ^6.0.0
  
  # 函数式编程
  dartz: ^0.10.1
  equatable: ^2.0.5
  
  # 依赖注入
  get_it: ^7.6.0
  
  # 网络请求
  dio: ^5.0.0
  
  # 本地存储
  shared_preferences: ^2.2.0
  
  # 网络状态
  connectivity_plus: ^5.0.0
```

## 🎓 学习资源

- [Clean Architecture by Uncle Bob](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [Flutter Clean Architecture](https://resocoder.com/flutter-clean-architecture-tdd/)
- [SOLID Principles](https://en.wikipedia.org/wiki/SOLID)

---

## ⚠️ 注意事项

1. **Entity vs Model**
   - Entity：领域层，纯业务对象
   - Model：数据层，负责序列化

2. **不要跨层访问**
   - Presentation 不能直接访问 Data
   - 必须通过 Domain 层

3. **使用依赖注入**
   - 不要在类中直接 new 对象
   - 通过构造函数注入依赖

4. **错误处理**
   - DataSource 抛出 Exception
   - Repository 返回 Either<Failure, T>
   - Provider 处理 Failure

5. **测试优先**
   - 先写测试，再写实现
   - Domain 层必须 100% 测试覆盖
