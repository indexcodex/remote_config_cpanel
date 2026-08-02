import 'feature_payload.dart';

class ConditionData {
  ConditionData(this.enabled, this.visible, this.payload);

  factory ConditionData.fromJson(Map<String, dynamic> json) {
    return ConditionData(
      json['enabled'] as bool,
      json['visible'] as bool,
      json['payload'] == null
          ? null
          : FeaturePayload.fromJson(json['payload'] as Map<String, dynamic>),
    );
  }

  final bool enabled;
  final bool visible;
  final FeaturePayload? payload;

  Map<String, dynamic> toJson() {
    return {
      'enabled': enabled,
      'visible': visible,
      'payload': payload?.toJson(),
    };
  }
}
