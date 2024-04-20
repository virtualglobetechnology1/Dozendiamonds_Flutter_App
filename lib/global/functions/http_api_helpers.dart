import 'dart:convert';

import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:http/http.dart';

bool httpStatusChecker(Response response) {
  try {
    switch (response.statusCode) {
      case 200:
        {
          return true;
        }
      case 201:
        {
          return true;
        }
      case 400:
        {
          try {
            Map<String, dynamic> apiResponse = jsonDecode(response.body);
            String errTitle = "";
            String errSuggestion = "";
            if (apiResponse.containsKey('error')) {
              if ((apiResponse['error'] as Map<String, dynamic>)
                  .containsKey('description')) {
                errTitle = apiResponse['error']['description'];
              }
              if ((apiResponse['error'] as Map<String, dynamic>)
                  .containsKey('suggestion')) {
                errSuggestion = apiResponse['error']['suggestion'];
              }
            } else {
              throw HttpApiException(errorCode: 500);
            }
            throw HttpApiException(
                errorCode: 500,
                errorTitle: errTitle,
                errorSuggestion: errSuggestion);
          } catch (e) {
            throw HttpApiException(errorCode: 500);
          }
        }
      case 404:
        {
          try {
            Map<String, dynamic> apiResponse = jsonDecode(response.body);
            String errTitle = "";
            String errSuggestion = "";
            if (apiResponse.containsKey('error')) {
              if ((apiResponse['error'] as Map<String, dynamic>)
                  .containsKey('description')) {
                errTitle = apiResponse['error']['description'];
              }
              if ((apiResponse['error'] as Map<String, dynamic>)
                  .containsKey('suggestion')) {
                errSuggestion = apiResponse['error']['suggestion'];
              }
            } else {
              throw HttpApiException(errorCode: 404);
            }
            throw HttpApiException(
                errorCode: 404,
                errorTitle: errTitle,
                errorSuggestion: errSuggestion);
          } catch (e) {
            throw HttpApiException(errorCode: 404);
          }
        }
      case 408:
        {
          try {
            Map<String, dynamic> apiResponse = jsonDecode(response.body);
            String errTitle = "";
            String errSuggestion = "";
            if (apiResponse.containsKey('error')) {
              if ((apiResponse['error'] as Map<String, dynamic>)
                  .containsKey('description')) {
                errTitle = apiResponse['error']['description'];
              }
              if ((apiResponse['error'] as Map<String, dynamic>)
                  .containsKey('suggestion')) {
                errSuggestion = apiResponse['error']['suggestion'];
              }
            } else {
              throw HttpApiException(errorCode: 408);
            }
            throw HttpApiException(
                errorCode: 408,
                errorTitle: errTitle,
                errorSuggestion: errSuggestion);
          } catch (e) {
            throw HttpApiException(errorCode: 408);
          }
        }
      case 502:
        {
          throw HttpApiException(
              errorCode: 502,
              errorTitle:
                  "Unable to process request:\n Our servers are currently unavailable.",
              errorSuggestion: "Please try again later!");
        }
      case 500:
        {
          try {
            Map<String, dynamic> apiResponse = jsonDecode(response.body);
            String errTitle = "Internal server error.";
            String errSuggestion = "Please try again later!";
            if (apiResponse.containsKey('error')) {
              if ((apiResponse['error'] as Map<String, dynamic>)
                  .containsKey('description')) {
                errTitle = apiResponse['error']['description'];
              }
              if ((apiResponse['error'] as Map<String, dynamic>)
                  .containsKey('suggestion')) {
                errSuggestion = apiResponse['error']['suggestion'];
              }
            } else {
              throw HttpApiException(errorCode: 500);
            }
            throw HttpApiException(
                errorCode: 500,
                errorTitle: errTitle,
                errorSuggestion: errSuggestion);
          } catch (e) {
            throw HttpApiException(errorCode: 500);
          }
        }
      default:
        {
          return true;
        }
    }
  } on HttpApiException catch (e) {
    print("err ${e.errorTitle}");
    throw e;
  }
}
