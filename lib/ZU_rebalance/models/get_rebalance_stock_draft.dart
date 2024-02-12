class GetRebalanceStockDraftResponse {
  bool? error;
  String? rebalanceFrequency;
  int? regId;
  int? orderId;
  List<Data>? data;

  GetRebalanceStockDraftResponse(
      {this.error,
      this.rebalanceFrequency,
      this.regId,
      this.orderId,
      this.data});

  GetRebalanceStockDraftResponse.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    rebalanceFrequency = json['rebalanceFrequency'];
    regId = json['reg_id'];
    orderId = json['order_id'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['error'] = error;
    data['rebalanceFrequency'] = rebalanceFrequency;
    data['reg_id'] = regId;
    data['order_id'] = orderId;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? symIssuerName;
  String? symSecurityId;
  String? symGroup;
  String? symExchange;
  String? symSecurityName;
  String? symSymbol;
  String? stockCurrentPrice;
  String? symSectorName;
  int? symId;

  Data(
      {this.symIssuerName,
      this.symSecurityId,
      this.symGroup,
      this.symExchange,
      this.symSecurityName,
      this.symSymbol,
      this.stockCurrentPrice,
      this.symSectorName,
      this.symId});

  Data.fromJson(Map<String, dynamic> json) {
    symIssuerName = json['sym_issuer_name'];
    stockCurrentPrice = json['stock_current_price'];
    symSecurityId = json['sym_security_id'];
    symGroup = json['sym_group'];
    symExchange = json['sym_exchange'];
    symSecurityName = json['sym_security_name'];
    symSymbol = json['sym_symbol'];
    symSectorName = json['sym_sector_name'];
    symId = json['sym_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['sym_issuer_name'] = symIssuerName;
    data['stock_current_price'] = stockCurrentPrice;
    data['sym_security_id'] = symSecurityId;
    data['sym_group'] = symGroup;
    data['sym_exchange'] = symExchange;
    data['sym_security_name'] = symSecurityName;
    data['sym_symbol'] = symSymbol;
    data['sym_sector_name'] = symSectorName;
    data['sym_id'] = symId;
    return data;
  }
}
