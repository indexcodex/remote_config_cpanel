import 'package:dart_client/test/model/test_request.dart';

abstract class TestBlocEvent {}

class TestEvent extends TestBlocEvent {
  TestEvent(this.testRequest);
  final TestRequest testRequest;
}
