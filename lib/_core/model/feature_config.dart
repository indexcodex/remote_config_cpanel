import 'condition_data.dart';
import 'version_condition.dart';

class FeatureConfig {
  factory FeatureConfig.fromJson(Map<String, dynamic> json) {
    return FeatureConfig(
      List<String>.from(json['allow']),
      List<String>.from(json['target']),
      json['override'] == null
          ? null
          : VersionCondition.fromJson(json['override'] as Map<String, dynamic>),
      ConditionData.fromJson(json['onConditionTrue'] as Map<String, dynamic>),
      ConditionData.fromJson(json['onConditionFalse'] as Map<String, dynamic>),
    );
  }
  FeatureConfig(
    this.allowList,
    this.targetOS,
    this.override,
    this.onConditionTrue,
    this.onConditionFalse,
  );

  final List<String> allowList;
  final List<String> targetOS;
  final VersionCondition? override;
  final ConditionData onConditionTrue;
  final ConditionData onConditionFalse;

  Map<String, dynamic> toJson() {
    return {
      'allow': allowList,
      'target': targetOS,
      if (override != null) 'override': override!.toJson(),
      'onConditionTrue': onConditionTrue.toJson(),
      'onConditionFalse': onConditionFalse.toJson(),
    };
  }
}
