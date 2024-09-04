
  // Future<TotalCashAvailableResponse> totalCashAvailable() async {
  //   try {
  //     var accessToken = await _generateToken;

  //     final userId = await _getUserID;
  //     var url = Uri.parse("$baseUrl$userId/useraccounttcavalue");
  //     var response = await http.get(url, headers: {
  //       "Content-Type": "application/json",
  //       ApiConstant.authorizationHeaderKeyName: accessToken,
  //     });
  //     if (httpStatusChecker(response)) {
  //       return TotalCashAvailableResponse().fromJson(jsonDecode(response.body));
  //     } else {
  //       throw HttpApiException(errorCode: 404);
  //     }
  //   } catch (e) {
  //     throw e;
  //   }
  // }
