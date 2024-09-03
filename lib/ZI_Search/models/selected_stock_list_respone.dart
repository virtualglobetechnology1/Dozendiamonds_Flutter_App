class SelectedStockListResponse {
  bool? status;
  String? message;
  Success? success;
  List<Data>? data;

  SelectedStockListResponse(
      {this.status, this.message, this.success, this.data});

  SelectedStockListResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    success =
        json['success'] != null ? new Success.fromJson(json['success']) : null;
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.success != null) {
      data['success'] = this.success!.toJson();
    }
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Success {
  String? description;
  String? suggestion;

  Success({this.description, this.suggestion});

  Success.fromJson(Map<String, dynamic> json) {
    description = json['description'];
    suggestion = json['suggestion'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['description'] = this.description;
    data['suggestion'] = this.suggestion;
    return data;
  }
}

class Data {
  int? symSecurityCode;
  String? symIssuerName;
  String? symSecurityId;
  String? symGroup;
  String? symExchange;
  String? symSecurityName;
  String? symSectorName;
  int? symId;
  String? symSymbol;
  String? stockCurrentPrice;

  Data(
      {this.symSecurityCode,
      this.symIssuerName,
      this.symSecurityId,
      this.symGroup,
      this.symExchange,
      this.symSecurityName,
      this.symSectorName,
      this.symId,
      this.symSymbol,
      this.stockCurrentPrice});

  Data.fromJson(Map<String, dynamic> json) {
    symSecurityCode = json['sym_security_code'];
    symIssuerName = json['sym_issuer_name'];
    symSecurityId = json['sym_security_id'];
    symGroup = json['sym_group'];
    symExchange = json['sym_exchange'];
    symSecurityName = json['sym_security_name'];
    symSectorName = json['sym_sector_name'];
    symId = json['sym_id'];
    symSymbol = json['sym_symbol'];
    stockCurrentPrice = json['stock_current_price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['sym_security_code'] = this.symSecurityCode;
    data['sym_issuer_name'] = this.symIssuerName;
    data['sym_security_id'] = this.symSecurityId;
    data['sym_group'] = this.symGroup;
    data['sym_exchange'] = this.symExchange;
    data['sym_security_name'] = this.symSecurityName;
    data['sym_sector_name'] = this.symSectorName;
    data['sym_id'] = this.symId;
    data['sym_symbol'] = this.symSymbol;
    data['stock_current_price'] = this.stockCurrentPrice;
    return data;
  }
}
