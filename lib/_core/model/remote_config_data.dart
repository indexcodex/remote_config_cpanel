import 'feature_config.dart';
import 'master_list.dart';
import 'version_condition.dart';

class RemoteConfigData {
  RemoteConfigData(
    this.main,
    this.masterList,
    Map<String, FeatureConfig> config,
  ) : config = _sortMapByKeys(config);

  factory RemoteConfigData.fromJson(Map<String, dynamic> json) {
    return RemoteConfigData(
      VersionCondition.fromJson(json['main']),
      MasterList.fromJson(json['masterList']),
      (json['config'] as Map<String, dynamic>).map(
        (key, value) => MapEntry(
          key,
          FeatureConfig.fromJson(value as Map<String, dynamic>),
        ),
      ),
    );
  }

  final VersionCondition main;
  final MasterList masterList;
  final Map<String, FeatureConfig> config;

  RemoteConfigData copyWith({
    VersionCondition? main,
    MasterList? masterList,
    Map<String, FeatureConfig>? config,
  }) {
    return RemoteConfigData(
      main ?? this.main,
      masterList ?? this.masterList,
      config ?? this.config,
    );
  }

  RemoteConfigData searchConfig(String query) {
    final filtered = Map.fromEntries(
      config.entries.where(
        (entry) => entry.key.toLowerCase().contains(query.toLowerCase()),
      ),
    );

    return copyWith(config: filtered);
  }

  /// Adds a new feature config.
  /// If the key already exists, it is replaced.
  RemoteConfigData addConfig(String key, FeatureConfig featureConfig) {
    final newConfig = Map<String, FeatureConfig>.from(config);

    newConfig[key] = featureConfig;

    return copyWith(config: newConfig);
  }

  /// Updates an existing config.
  RemoteConfigData updateConfig(String key, FeatureConfig featureConfig) {
    final newConfig = Map<String, FeatureConfig>.from(config);

    newConfig[key] = featureConfig;

    return copyWith(config: newConfig);
  }

  /// Removes a config.
  RemoteConfigData removeConfig(String key) {
    final newConfig = Map<String, FeatureConfig>.from(config)..remove(key);

    return copyWith(config: newConfig);
  }

  Map<String, dynamic> toJson() {
    return {
      'main': main.toJson(),
      'masterList': masterList.toJson(),
      'config': config.map((key, value) => MapEntry(key, value.toJson())),
    };
  }
}

Map<String, T> _sortMapByKeys<T>(Map<String, T> dataMap) {
  return Map.fromEntries(
    dataMap.entries.toList()..sort((a, b) => a.key.compareTo(b.key)),
  );
}
