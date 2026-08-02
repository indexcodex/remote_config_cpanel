class TestRequest {
  TestRequest({required this.otp, required this.username});

  factory TestRequest.fromJson(Map<String, dynamic> json) {
    return TestRequest(
      otp: json['otp'] as int,
      username: json['userName'] as String,
    );
  }

  final int otp;
  final String username;

  Map<String, dynamic> toJson() {
    return {'otp': otp, 'userName': username};
  }
}
