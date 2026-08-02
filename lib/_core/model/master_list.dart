class MasterList {
  MasterList({required this.allow, required this.target});

  factory MasterList.fromJson(Map<String, dynamic> json) {
    return MasterList(
      allow: List<String>.from(json['allow'] ?? []),
      target: List<String>.from(json['target'] ?? []),
    );
  }

  final List<String> allow;
  final List<String> target;

  Map<String, dynamic> toJson() {
    return {'allow': allow, 'target': target};
  }
}
