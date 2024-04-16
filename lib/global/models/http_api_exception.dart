class HttpApiException {
  String errorMessage;
  int errorCode;

  HttpApiException(
      {required this.errorCode, this.errorMessage = "Something went wrong!"});
}
