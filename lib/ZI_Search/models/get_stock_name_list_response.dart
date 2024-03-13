import '../../global/models/api_request_response.dart';

class GetStockNameListResponse implements ApiRequestResponse {
  String? symIssuerName;
  String? symSecurityId;
  String? symGroup;
  String? symExchange;
  String? symSymbol;
  int? symId;
  String? symSecurityName;
  String? symSectorName;

  GetStockNameListResponse({
    this.symIssuerName,
    this.symSecurityId,
    this.symGroup,
    this.symId,
    this.symSymbol,
    this.symExchange,
    this.symSecurityName,
    this.symSectorName,
  });

  @override
  GetStockNameListResponse fromJson(Map<String, dynamic> json) {
    symIssuerName = json['sym_issuer_name'];
    symSecurityId = json['sym_security_id'];
    symGroup = json['sym_group'];
    symId = json['sym_id'];
    symSymbol = json['sym_symbol'];
    symExchange = json['sym_exchange'];
    symSecurityName = json['sym_security_name'];
    symSectorName = json['sym_sector_name'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['sym_issuer_name'] = symIssuerName;
    data['sym_security_id'] = symSecurityId;
    data['sym_id'] = symId;
    data['sym_group'] = symGroup;
    data['sym_symbol'] = symSymbol;
    data['sym_exchange'] = symExchange;
    data['sym_security_name'] = symSecurityName;
    data['sym_sector_name'] = symSectorName;
    return data;
  }
}
