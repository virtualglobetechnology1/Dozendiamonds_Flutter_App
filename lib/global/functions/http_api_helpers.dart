import 'package:dozen_diamond/global/models/http_api_exception.dart';

bool httpStatusChecker(int httpStatusCode) {
  try {
    switch (httpStatusCode) {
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
          throw HttpApiException(
              errorCode: 400,
              errorMessage:
                  "Oops! Something went wrong with your request. Please try again.");
        }
      case 408:
        {
          throw HttpApiException(
              errorCode: 408,
              errorMessage:
                  "It seems that there was a delay in processing your request. Please try again later");
        }
      case 502:
        {
          throw HttpApiException(
              errorCode: 502,
              errorMessage:
                  "Unable to process request: Our servers are currently unavailable. Please try again later!");
        }
      case 500:
        {
          throw HttpApiException(
              errorCode: 500,
              errorMessage:
                  "Oops! Something went wrong with your request. Please try again.");
        }
      default:
        {
          return true;
        }
    }
  } catch (e) {
    throw e;
  }
}
