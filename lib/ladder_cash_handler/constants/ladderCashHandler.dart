import 'package:dozen_diamond/AB_Ladder/models/get_ladder_response.dart';
import 'package:dozen_diamond/AB_Ladder/services/ladder_rest_api_service.dart';
import 'package:dozen_diamond/global/constants/currency_constants.dart';

class LadderCashHandler {
  void calculateAllValues() async {
    CurrencyConstants currencyConstants = new CurrencyConstants();
    GetLadderResponse res =
        await LadderRestApiService().getLadder(currencyConstants) ??
            GetLadderResponse();
    for (int i = 0; i < res.data!.length; i++) {
      for (int j = 0; j < res.data![i].ladderData!.length; j++) {
        double currentPrice =
            double.tryParse(res.data![i].currentPrice ?? "0.0") ?? 0.0;
        LadderData ladderData = res.data![i].ladderData![j];
// numberOfStepsAboveCurrentPrice = ladderData.ladTargetPrice - ladder
      }
    }
  }
}
