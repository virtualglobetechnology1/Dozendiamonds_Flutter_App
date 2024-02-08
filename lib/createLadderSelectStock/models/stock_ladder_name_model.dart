import 'package:dozen_diamond/createLadderSelectStock/models/ladder_model.dart';

class StockLadderNameModel {
  String? stockName;
  List<LadderModel>? stockLadders;
  int? userClpID;
  StockLadderNameModel(
      {required this.stockName,
      required this.stockLadders,
      required this.userClpID});
}
