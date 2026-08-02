import 'package:dart_client/test/bloc/bloc.dart';
import 'package:dart_client/test/bloc/bloc_event.dart';
import 'package:dart_client/test/bloc/bloc_state.dart';
import 'package:dart_client/test/model/test_request.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TestMainScreen extends StatefulWidget {
  const TestMainScreen({super.key});

  @override
  State<TestMainScreen> createState() => _TestMainScreenState();
}

class _TestMainScreenState extends State<TestMainScreen> {
  /// prevent multiple api calls
  bool isNetworkBusy = false;

  /// receive api response status
  bool? hasError;

  /// hide/show api response status
  bool showStatus = false;

  /// data to pass to next screen
  String apiResponseStatus = 'loading';

  TestRequest successRequest = TestRequest(otp: 123123, username: 'JohnDoe');
  TestRequest failedRequest = TestRequest(otp: 000000, username: 'JohnDoe');

  void callApi(TestRequest testModel) {
    if (!isNetworkBusy) {
      isNetworkBusy = true;
      debugPrint('api call fired');
      hasError = null;
      showStatus = true;
      BlocProvider.of<TestBloc>(context).add(TestEvent(testModel));
      setState(() {});
    }
  }

  /// show api call status
  Widget get apiStatus {
    if (hasError == null) {
      return const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator.adaptive(),
          SizedBox(width: 8),
          Text('loading..', textAlign: TextAlign.center),
        ],
      );
    }

    if (hasError == true) {
      apiResponseStatus = 'failed';
      return const Text(
        'failed',
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.red),
      );
    }

    apiResponseStatus = 'success';
    return const Text(
      'success',
      textAlign: TextAlign.center,
      style: TextStyle(color: Colors.green),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TestBloc, TestBlocState>(
      listener: (context, state) {
        isNetworkBusy = false;
        hasError = state.hasError;
        setState(() {});
      },
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: const Text('Test Main Screen'),
          centerTitle: false,
        ),
        body: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.api, size: 64),
              const Divider(height: 32),
              const Text('Test Main Screen', style: TextStyle(fontSize: 24)),
              const Text('accessible via test_main_screen.dart'),
              const Divider(height: 32),
              Visibility(
                visible: showStatus,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: apiStatus,
                ),
              ),
              SizedBox(
                width: 200,
                child: FilledButton.tonal(
                  onPressed: () => callApi(successRequest),
                  child: const Text('Simulate API Success'),
                ),
              ),
              SizedBox(
                width: 200,
                child: FilledButton.tonal(
                  onPressed: () => callApi(failedRequest),
                  child: const Text('Simulate API Failed'),
                ),
              ),
              Visibility(
                visible: hasError != null,
                child: Container(
                  margin: const EdgeInsets.only(top: 16),
                  child: GestureDetector(
                    child: const Text('Pass status to next screen'),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        '/test_sub_screen',
                        arguments: {'status': apiResponseStatus},
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
