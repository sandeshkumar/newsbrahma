import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_model.freezed.dart';
part 'subscription_model.g.dart';

@freezed
class SubscriptionModel with _$SubscriptionModel {
  const factory SubscriptionModel({
    required String id,
    required String userId,
    required String planType,
    required int amountCents,
    @Default('INR') String currency,
    String? gatewaySubId,
    String? gatewayPaymentId,
    required String status,
    required DateTime startsAt,
    required DateTime expiresAt,
    DateTime? cancelledAt,
    @Default({}) Map<String, dynamic> metadata,
  }) = _SubscriptionModel;

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionModelFromJson(json);
}
