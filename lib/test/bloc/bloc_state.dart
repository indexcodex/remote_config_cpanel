import 'package:dart_client/test/model/test_response.dart';

class TestBlocState {
  const TestBlocState({required this.testResponse, required this.hasError});
  final TestResponse? testResponse;
  final bool? hasError;

  TestBlocState copyWith({TestResponse? testResponse, bool? hasError}) {
    return TestBlocState(
      testResponse: testResponse ?? this.testResponse,
      hasError: hasError ?? this.hasError,
    );
  }
}
