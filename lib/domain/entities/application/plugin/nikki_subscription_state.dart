import 'package:op_assistant/domain/entities/application/plugin/nikki_subscription_entity.dart';

class NikkiSubscriptionState {
  List<NikkiSubscriptionEntity> subscriptions;  // Nikki订阅列表
  String? selectedSubscriptionName; // UI界面选择的项
  String? currentSubscriptionName;  // Nikki正在生效的项

  NikkiSubscriptionState({
    required this.subscriptions,
    this.selectedSubscriptionName = null,
    required this.currentSubscriptionName,
  });

  NikkiSubscriptionState copyWith({
    List<NikkiSubscriptionEntity>? subscriptions,
    String? selectedSubscriptionName,
    String? currentSubscriptionName,
  }) {
    return NikkiSubscriptionState(
      subscriptions: subscriptions ?? this.subscriptions,
      selectedSubscriptionName: selectedSubscriptionName?? this.selectedSubscriptionName,
      currentSubscriptionName: currentSubscriptionName ?? this.currentSubscriptionName,
    );
  }
}