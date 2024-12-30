class AppConfigResponse {
  String? appName;
  String? versionFrontend;
  String? versionBackend;
  String? versionServer;
  Logo? logo;
  Developer? developer;
  Features? features;
  ApiConfig? apiConfig;
  BuildInfo? buildInfo;

  AppConfigResponse(
      {this.appName,
        this.versionFrontend,
        this.versionBackend,
        this.versionServer,
        this.logo,
        this.developer,
        this.features,
        this.apiConfig,
        this.buildInfo});

  AppConfigResponse.fromJson(Map<String, dynamic> json) {
    appName = json['appName'];
    versionFrontend = json['version_frontend'];
    versionBackend = json['version_backend'];
    versionServer = json['version_server'];
    logo = json['logo'] != null ? new Logo.fromJson(json['logo']) : null;
    developer = json['developer'] != null
        ? new Developer.fromJson(json['developer'])
        : null;
    features = json['features'] != null
        ? new Features.fromJson(json['features'])
        : null;
    apiConfig = json['apiConfig'] != null
        ? new ApiConfig.fromJson(json['apiConfig'])
        : null;
    buildInfo = json['buildInfo'] != null
        ? new BuildInfo.fromJson(json['buildInfo'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['appName'] = this.appName;
    data['version_frontend'] = this.versionFrontend;
    data['version_backend'] = this.versionBackend;
    data['version_server'] = this.versionServer;
    if (this.logo != null) {
      data['logo'] = this.logo!.toJson();
    }
    if (this.developer != null) {
      data['developer'] = this.developer!.toJson();
    }
    if (this.features != null) {
      data['features'] = this.features!.toJson();
    }
    if (this.apiConfig != null) {
      data['apiConfig'] = this.apiConfig!.toJson();
    }
    if (this.buildInfo != null) {
      data['buildInfo'] = this.buildInfo!.toJson();
    }
    return data;
  }
}

class Logo {
  String? koshUrl;
  String? ddUrl;

  Logo({this.koshUrl, this.ddUrl});

  Logo.fromJson(Map<String, dynamic> json) {
    koshUrl = json['kosh_url'];
    ddUrl = json['dd_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['kosh_url'] = this.koshUrl;
    data['dd_url'] = this.ddUrl;
    return data;
  }
}

class Developer {
  String? name;
  String? contactEmail;
  String? website;

  Developer({this.name, this.contactEmail, this.website});

  Developer.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    contactEmail = json['contactEmail'];
    website = json['website'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['contactEmail'] = this.contactEmail;
    data['website'] = this.website;
    return data;
  }
}

class Features {
  bool? darkMode;
  bool? offlineSupport;
  List<String>? multiLanguage;

  Features({this.darkMode, this.offlineSupport, this.multiLanguage});

  Features.fromJson(Map<String, dynamic> json) {
    darkMode = json['darkMode'];
    offlineSupport = json['offlineSupport'];
    multiLanguage = json['multiLanguage'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['darkMode'] = this.darkMode;
    data['offlineSupport'] = this.offlineSupport;
    data['multiLanguage'] = this.multiLanguage;
    return data;
  }
}

class ApiConfig {
  String? baseUrl;
  int? timeout;

  ApiConfig({this.baseUrl, this.timeout});

  ApiConfig.fromJson(Map<String, dynamic> json) {
    baseUrl = json['baseUrl'];
    timeout = json['timeout'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['baseUrl'] = this.baseUrl;
    data['timeout'] = this.timeout;
    return data;
  }
}

class BuildInfo {
  String? buildDate;
  int? buildNumber;

  BuildInfo({this.buildDate, this.buildNumber});

  BuildInfo.fromJson(Map<String, dynamic> json) {
    buildDate = json['buildDate'];
    buildNumber = json['buildNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['buildDate'] = this.buildDate;
    data['buildNumber'] = this.buildNumber;
    return data;
  }
}