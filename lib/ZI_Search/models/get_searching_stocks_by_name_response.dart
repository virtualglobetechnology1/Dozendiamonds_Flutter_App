import '../../global/models/api_request_response.dart';

class GetSearchingStocksByNameResponse implements ApiRequestResponse {
  List<Data>? data;
  String? msg;
  bool? status;

  GetSearchingStocksByNameResponse({this.data, this.msg, this.status});

  @override
  GetSearchingStocksByNameResponse fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data().fromJson(v));
      });
    }
    msg = json['msg'];
    status = json['status'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['msg'] = msg;
    data['status'] = status;
    return data;
  }
}

class Data implements ApiRequestResponse {
  int? symId;
  int? symSecurityCode;
  String? symExchange;
  String? symIssuerName;
  String? symSecurityId;
  String? symSecurityName;
  String? symStatus;
  String? symGroup;
  int? symFaceValue;
  String? symIsinNo;
  String? symIndustry;
  String? symInstrument;
  String? symSectorName;
  String? symIndustryNewName;
  String? symIgroupName;
  String? symIsubgroupName;

  Data({
    this.symId,
    this.symSecurityCode,
    this.symExchange,
    this.symIssuerName,
    this.symSecurityId,
    this.symSecurityName,
    this.symStatus,
    this.symGroup,
    this.symFaceValue,
    this.symIsinNo,
    this.symIndustry,
    this.symInstrument,
    this.symSectorName,
    this.symIndustryNewName,
    this.symIgroupName,
    this.symIsubgroupName,
  });

  @override
  Data fromJson(Map<String, dynamic> json) {
    symId = json['sym_id'];
    symSecurityCode = json['sym_security_code'];
    symExchange = json['sym_exchange'];
    symIssuerName = json['sym_issuer_name'];
    symSecurityId = json['sym_security_id'];
    symSecurityName = json['sym_security_name'];
    symStatus = json['sym_status'];
    symGroup = json['sym_group'];
    symFaceValue = json['sym_face_value'];
    symIsinNo = json['sym_isin_no'];
    symIndustry = json['sym_industry'];
    symInstrument = json['sym_instrument'];
    symSectorName = json['sym_sector_name'];
    symIndustryNewName = json['sym_industry_new_name'];
    symIgroupName = json['sym_igroup_name'];
    symIsubgroupName = json['sym_isubgroup_name'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['sym_id'] = symId;
    data['sym_security_code'] = symSecurityCode;
    data['sym_exchange'] = symExchange;
    data['sym_issuer_name'] = symIssuerName;
    data['sym_security_id'] = symSecurityId;
    data['sym_security_name'] = symSecurityName;
    data['sym_status'] = symStatus;
    data['sym_group'] = symGroup;
    data['sym_face_value'] = symFaceValue;
    data['sym_isin_no'] = symIsinNo;
    data['sym_industry'] = symIndustry;
    data['sym_instrument'] = symInstrument;
    data['sym_sector_name'] = symSectorName;
    data['sym_industry_new_name'] = symIndustryNewName;
    data['sym_igroup_name'] = symIgroupName;
    data['sym_isubgroup_name'] = symIsubgroupName;
    return data;
  }
}
