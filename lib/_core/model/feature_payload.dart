class FeaturePayload {
  factory FeaturePayload.fromJson(Map<String, dynamic> json) {
    return FeaturePayload(
      string: json['string'] as String?,
      integer: json['integer'] as int?,
      decimal: (json['decimal'] as num?)?.toDouble(),
      list: (json['list'] as List<dynamic>?)?.cast<String>(),
      map: (json['map'] as Map<String, dynamic>?)?.map(
        (key, value) => MapEntry(key, value as String),
      ),
      boolean: json['boolean'] as bool?,
    );
  }
  FeaturePayload({
    this.string,
    this.integer,
    this.decimal,
    this.list,
    this.map,
    this.boolean,
  });

  final String? string;
  final int? integer;
  final double? decimal;
  final List<String>? list;
  final Map<String, dynamic>? map;
  final bool? boolean;

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{
      'string': string,
      'integer': integer,
      'decimal': decimal,
      'list': list,
      'map': map,
      'boolean': boolean,
    }..removeWhere((key, value) => value == null);

    return json;
  }
}
