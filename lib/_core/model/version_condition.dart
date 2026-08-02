class VersionCondition {
  factory VersionCondition.fromJson(Map<String, dynamic> json) {
    return VersionCondition(
      json['version'] as String,
      json['condition'] as String,
    );
  }
  VersionCondition(this.version, this.condition);

  final String version;
  final String condition;

  Map<String, dynamic> toJson() {
    return {'version': version, 'condition': condition};
  }
}
