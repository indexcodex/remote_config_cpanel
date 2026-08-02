import 'package:dart_client/test/bloc/bloc_event.dart';
import 'package:dart_client/test/bloc/bloc_state.dart';
import 'package:dart_client/test/bridge/test_bridge.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

const TestBlocState _initState = TestBlocState(
  testResponse: null,
  hasError: false,
);

class TestBloc extends Bloc<TestBlocEvent, TestBlocState> {
  TestBloc() : super(_initState) {
    on<TestEvent>(_testEvent);
  }

  Future<void> _testEvent(TestEvent event, Emitter<TestBlocState> emit) async {
    try {
      var response = await testBridge(event.testRequest);
      emit(state.copyWith(testResponse: response, hasError: false));
    } catch (e) {
      emit(state.copyWith(hasError: true));
    }
  }
}
