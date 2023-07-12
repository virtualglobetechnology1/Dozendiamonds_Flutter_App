class GetUserAccountDetailsModel {
  int? usrAccuntId;
  String? usrAccuntNva;
  String? usrAccuntTca;
  String? usrAccuntUnrealizedPOrL;
  String? usrAccuntRealizedPOrL;
  String? usrAccuntBalance;
  String? usrAccuntPositionValue;
  String? usrAccuntTrade;
  String? usrAccuntOrders;
  int? userId;
  String? createdAt;
  String? updatedAt;

  GetUserAccountDetailsModel(
      {this.usrAccuntId,
      this.usrAccuntNva,
      this.usrAccuntTca,
      this.usrAccuntUnrealizedPOrL,
      this.usrAccuntRealizedPOrL,
      this.usrAccuntBalance,
      this.usrAccuntPositionValue,
      this.usrAccuntTrade,
      this.usrAccuntOrders,
      this.userId,
      this.createdAt,
      this.updatedAt});
}
