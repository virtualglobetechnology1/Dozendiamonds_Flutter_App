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
      case 204:
        {
          return true;
        }
      case 400:
        {
          try {
            Map<String, dynamic> apiResponse = jsonDecode(response.body);
            String errTitle = "Oops! Something went wrong.";
            String errSuggestion =
                "We encountered a problem processing your request. It seems there's an issue with the information you provided.";
            if (apiResponse.containsKey('error')) {
              if ((apiResponse['error'] as Map<String, dynamic>)
                  .containsKey('description')) {
                errTitle = apiResponse['error']['description'];
              }
              if ((apiResponse['error'] as Map<String, dynamic>)
                  .containsKey('suggestion')) {
                errSuggestion = apiResponse['error']['suggestion'];
              }
            }
            throw HttpApiException(
                errorCode: 400,
                errorTitle: errTitle,
                errorSuggestion: errSuggestion);
          } catch (e) {
            throw e;
          }
        }
      case 404:
        {
          try {
            Map<String, dynamic> apiResponse = jsonDecode(response.body);
            String errTitle = "We couldn't find what you're looking for.";
            String errSuggestion =
                "The resource you're trying to access doesn't seem to exist.";
            if (apiResponse.containsKey('error')) {
              if ((apiResponse['error'] as Map<String, dynamic>)
                  .containsKey('description')) {
                errTitle = apiResponse['error']['description'];
              }
              if ((apiResponse['error'] as Map<String, dynamic>)
                  .containsKey('suggestion')) {
                errSuggestion = apiResponse['error']['suggestion'];
              }
            }
            throw HttpApiException(
                errorCode: 404,
                errorTitle: errTitle,
                errorSuggestion: errSuggestion);
          } catch (e) {
            throw e;
          }
        }
      case 408:
        {
          try {
            Map<String, dynamic> apiResponse = jsonDecode(response.body);
            String errTitle = "Oops! Your request took too long to process.";
            String errSuggestion =
                "It seems your request exceeded the time limit.";
            if (apiResponse.containsKey('error')) {
              if ((apiResponse['error'] as Map<String, dynamic>)
                  .containsKey('description')) {
                errTitle = apiResponse['error']['description'];
              }
              if ((apiResponse['error'] as Map<String, dynamic>)
                  .containsKey('suggestion')) {
                errSuggestion = apiResponse['error']['suggestion'];
              }
            }
            throw HttpApiException(
                errorCode: 408,
                errorTitle: errTitle,
                errorSuggestion: errSuggestion);
          } catch (e) {
            throw e;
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
            String errTitle = "Something unexpected happened on our end.";
            String errSuggestion =
                "We're experiencing technical difficulties that prevent us from fulfilling your request.";
            if (apiResponse.containsKey('error')) {
              if ((apiResponse['error'] as Map<String, dynamic>)
                  .containsKey('description')) {
                errTitle = apiResponse['error']['description'];
              }
              if ((apiResponse['error'] as Map<String, dynamic>)
                  .containsKey('suggestion')) {
                errSuggestion = apiResponse['error']['suggestion'];
              }
            }
            throw HttpApiException(
                errorCode: 500,
                errorTitle: errTitle,
                errorSuggestion: errSuggestion);
          } catch (e) {
            throw e;
          }
        }
      default:
        {
          try {
            Map<String, dynamic> apiResponse = jsonDecode(response.body);
            String errTitle = "Something unexpected happened on our end.";
            String errSuggestion =
                "We're experiencing technical difficulties that prevent us from fulfilling your request.";
            if (apiResponse.containsKey('error')) {
              if ((apiResponse['error'] as Map<String, dynamic>)
                  .containsKey('description')) {
                errTitle = apiResponse['error']['description'];
              }
              if ((apiResponse['error'] as Map<String, dynamic>)
                  .containsKey('suggestion')) {
                errSuggestion = apiResponse['error']['suggestion'];
              }
            }
            throw HttpApiException(
                errorCode: 500,
                errorTitle: errTitle,
                errorSuggestion: errSuggestion);
          } catch (e) {
            throw e;
          }
        }
    }
  } on HttpApiException catch (e) {
    throw e;
  }
}
