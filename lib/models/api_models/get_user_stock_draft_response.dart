class GetUserStockDraftResponse {
  String? symIssuerName;
  String? symSecurityId;
  String? symGroup;
  String? symExchange;
  String? symSecurityName;
  String? stockCurrentPrice;
  String? symSectorName;
  String? symSymbol;
  int? symId;

  GetUserStockDraftResponse(
      {this.symIssuerName,
      this.symSecurityId,
      this.symGroup,
      this.symExchange,
      this.symSecurityName,
      this.symSectorName,
      this.symSymbol,
      this.stockCurrentPrice,
      this.symId});

  GetUserStockDraftResponse.fromJson(Map<String, dynamic> json) {
    symIssuerName = json['sym_issuer_name'];
    stockCurrentPrice = json['stock_current_price'];
    symSecurityId = json['sym_security_id'];
    symGroup = json['sym_group'];
    symExchange = json['sym_exchange'];
    symSecurityName = json['sym_security_name'];
    symSectorName = json['sym_sector_name'];
    symSymbol = json['sym_symbol'];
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
    data['sym_sector_name'] = symSectorName;
    data['sym_symbol'] = symSymbol;
    data['sym_id'] = symId;
    return data;
  }
}
