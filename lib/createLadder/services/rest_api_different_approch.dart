//     //chatgpt version
//     Future<http.Response> _sendRequest(Uri url, HttpMethod method, {String? body}, Header head) async {
//     try {
//       switch (method) {
//         case HttpMethod.get:
//           return await http.get(url);
//         case HttpMethod.post:
//           return await http.post(url, body: body);
//         case HttpMethod.put:
//           return await http.put(url, body: body);
//         case HttpMethod.delete:
//           return await http.delete(url, body: body);
//         default:
//           throw Exception("Unsupported HTTP method");
//       }
//     } catch (e) {
//       rethrow;
//     }
//   }

//   Future<http.Response> _sendAuthorizedRequest(Uri url, HttpMethod method, String accessToken, {String? body}) async {
//     try {
//       var headers = {
//         "Content-Type": "application/json",
//         HttpApiConstant.authorizationHeaderKeyName: accessToken,
//       };
//       return await _sendRequest(url, method, body: body, headers: headers);
//     } catch (e) {
//       rethrow;
//     }
//   }
// }
// enum HttpMethod {get,post,put,delete}