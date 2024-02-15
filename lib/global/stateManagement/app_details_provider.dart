import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AppDetailsProvider extends ChangeNotifier {
  PackageInfo _packageInfo = PackageInfo(
    appName: 'Dozen Diamonds',
    packageName: 'Unknown',
    version: '',
    buildNumber: 'Unknown',
    buildSignature: 'Unknown',
    installerStore: 'Unknown',
  );

  PackageInfo get packageInfo => _packageInfo;

  Future<void> getAppPackageInfo() async {
    final info = await PackageInfo.fromPlatform();
    _packageInfo = info;
    notifyListeners();
  }
}
