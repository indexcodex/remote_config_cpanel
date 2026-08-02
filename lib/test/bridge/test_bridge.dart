import 'dart:convert';

import 'package:dart_client/test/api/test_api.dart';
import 'package:dart_client/test/model/test_request.dart';
import 'package:dart_client/test/model/test_response.dart';

Future<TestResponse> testBridge(TestRequest testRequest) async {
  // prepare the data to return
  TestResponse responseData = TestResponse();

  try {
    // build the json request
    String jsonRequest = jsonEncode(testRequest.toJson());
    // build the json response
    String jsonReponse = await testApi(jsonRequest);
    // comvert the jsonResponse to object
    responseData = TestResponse.fromJson(jsonDecode(jsonReponse));
  } catch (e) {
    // throw the error back to the caller
    rethrow;
  }

  // return the response object
  return responseData;
}
