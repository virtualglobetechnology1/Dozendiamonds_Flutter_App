class SearchByNameModel {
  int symId;
  int symSecurityCode;
  String symExchange;
  String symIssuerName;
  String symSecurityId;
  String symSecurityName;
  String symStatus;
  String symGroup;
  int symFaceValue;
  String symIsinNo;
  String symIndustry;
  String symInstrument;
  String symSectorName;
  String symIndustryNewName;
  bool isSelected;
  String symIgroupName;
  String symIsubgroupName;

  SearchByNameModel({
    this.isSelected = false,
    this.symId = 0,
    this.symSecurityCode = 0,
    this.symExchange = "",
    this.symFaceValue = 0,
    this.symIsinNo = "",
    this.symGroup = "",
    this.symIgroupName = "",
    this.symIsubgroupName = "",
    this.symIndustry = "",
    this.symSecurityName = "",
    this.symIndustryNewName = "",
    this.symInstrument = "",
    this.symSectorName = "",
    this.symIssuerName = "",
    this.symSecurityId = "",
    this.symStatus = "",
  });
}
