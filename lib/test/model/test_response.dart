class TestResponse {
  factory TestResponse.fromJson(Map<String, dynamic> json) {
    return TestResponse(
      userId: json['userId'] as String,
      userName: json['userName'] as String,
      loginStatus: json['loginStatus'] as String,
      profilePicture: json['profilePicture'] as String,
    );
  }
  TestResponse({
    this.userId,
    this.userName,
    this.loginStatus,
    this.profilePicture,
  });

  final String? userId;
  final String? userName;
  final String? loginStatus;
  final String? profilePicture;

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'userName': userName,
      'loginStatus': loginStatus,
      'profilePicture': profilePicture,
    };
  }
}
