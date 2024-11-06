class ApiConstant {
  // https://dduat.virtualglobetechnology.com
  // static const baseUrl = "https://uatdd.virtualglobetechnology.com/user/";
  // static const domain = 'https://uatdd.virtualglobetechnology.com';
  static const domain = 'https://api-app-backup-1.dozendiamonds.com';
  static const api = '/api';
  static const version = '1';
  static const baseUrl_v2 =
      "https://api-app-backup-1.dozendiamonds.com/api/v1/user/";
  static const baseUrl_withoutUser = "$domain/api/v1/";
  // static const baseUrl_v2 =
  //     "https://uatdd.virtualglobetechnology.com/api/v1/user/";

  // static const baseUrl = "https://uatdd.virtualglobetechnology.com/user/";
  // static const baseUrl1 = "https://uatdd.virtualglobetechnology.com/stocks/";
  // static const baseUrl2 =
  //     "https://uatdd.virtualglobetechnology.com/ladderRouter/user/";

  static const baseUrl = "https://api-app-backup-1.dozendiamonds.com/user/";
  static const baseUrl1 = "https://api-app-backup-1.dozendiamonds.com/stocks/";
  static const baseUrl2 =
      "https://api-app-backup-1.dozendiamonds.com/ladderRouter/user/";

  static const simpleBaseUrl = "$domain$api/v$version/";
  static const clientID = "DOZEN_DIAMONDS_CLIENT_ID";
  static const secretKey =
      "5+5`3LaZLjE[>nBq10tLcZ-{?/HlG]:uJZZ[A@LJZ/q+BcG^bBMtA(POv!}l2IohUBB/,%tNMep=B5]6GMLi:uJ}Bpm89`/FRlPG)Q8;K)~`:gI+I?";
  static const authorizationHeaderKeyName = "Authorization";
  static const Duration timeoutDuration = Duration(seconds: 30);
}
