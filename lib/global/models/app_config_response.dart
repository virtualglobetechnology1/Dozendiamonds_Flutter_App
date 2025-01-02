class AppConfigResponse {
  String? appName;
  String? versionFrontend;
  String? versionBackend;
  String? versionServer;
  Logo? logo;
  bool? subscriptionEnable;
  bool? realTradingEnable;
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
        this.subscriptionEnable = true,
        this.realTradingEnable = true,
        this.developer,
        this.features,
        this.apiConfig,
        this.buildInfo});

  AppConfigResponse.fromJson(Map<String, dynamic> json) {
    appName = json['app_name'];
    versionFrontend = json['version_frontend'];
    versionBackend = json['version_backend'];
    versionServer = json['version_server'];
    logo = json['logo'] != null ? new Logo.fromJson(json['logo']) : null;
    subscriptionEnable = json['subscription_enable'];
    realTradingEnable = json['real_trading_enable'];
    developer = json['developer'] != null
        ? new Developer.fromJson(json['developer'])
        : null;
    features = json['features'] != null
        ? new Features.fromJson(json['features'])
        : null;
    apiConfig = json['api_config'] != null
        ? new ApiConfig.fromJson(json['api_config'])
        : null;
    buildInfo = json['build_info'] != null
        ? new BuildInfo.fromJson(json['build_info'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['app_name'] = this.appName;
    data['version_frontend'] = this.versionFrontend;
    data['version_backend'] = this.versionBackend;
    data['version_server'] = this.versionServer;
    if (this.logo != null) {
      data['logo'] = this.logo!.toJson();
    }
    data['subscription_enable'] = this.subscriptionEnable;
    data['real_trading_enable'] = this.realTradingEnable;
    if (this.developer != null) {
      data['developer'] = this.developer!.toJson();
    }
    if (this.features != null) {
      data['features'] = this.features!.toJson();
    }
    if (this.apiConfig != null) {
      data['api_config'] = this.apiConfig!.toJson();
    }
    if (this.buildInfo != null) {
      data['build_info'] = this.buildInfo!.toJson();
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
    contactEmail = json['contact_email'];
    website = json['website'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['contact_email'] = this.contactEmail;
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
    darkMode = json['dark_mode'];
    offlineSupport = json['offline_support'];
    multiLanguage = json['multi_language'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['dark_mode'] = this.darkMode;
    data['offline_support'] = this.offlineSupport;
    data['multi_language'] = this.multiLanguage;
    return data;
  }
}

class ApiConfig {
  String? baseUrl;
  int? timeout;

  ApiConfig({this.baseUrl, this.timeout});

  ApiConfig.fromJson(Map<String, dynamic> json) {
    baseUrl = json['base_url'];
    timeout = json['timeout'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['base_url'] = this.baseUrl;
    data['timeout'] = this.timeout;
    return data;
  }
}

class BuildInfo {
  String? buildDate;
  int? buildNumber;

  BuildInfo({this.buildDate, this.buildNumber});

  BuildInfo.fromJson(Map<String, dynamic> json) {
    buildDate = json['build_date'];
    buildNumber = json['build_number'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['build_date'] = this.buildDate;
    data['build_number'] = this.buildNumber;
    return data;
  }
}