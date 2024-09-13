import 'package:dozen_diamond/createLadder/models/ladder_creation_tickers_response.dart';

class DummyUserStockAndLadderData {
  Future<LadderCreationTickerResponse> getDummyUserStockAndLadder() async {
    LadderCreationTickerResponse? value = LadderCreationTickerResponse(
        status: true,
        message: "ladder creation tickers fetched successfully",
        data: Data(
          ladderCreationTickerList: [
            LadderCreationTickerList(
              ssId: 280,
              ssRegId: 721,
              ssTickerId: 3637,
              ssTicker: "TCS",
              ssCurrentPrice: "4551.00",
              ssExchange: "BSE",
              ssCashAllocated: "333333.33",
              ladderDetails: [],
            ),
            LadderCreationTickerList(
              ssId: 294,
              ssRegId: 721,
              ssTickerId: 53,
              ssTicker: "AARTIIND",
              ssCurrentPrice: "4551.00",
              ssExchange: "BSE",
              ssCashAllocated: "333333.33",
              ladderDetails: [],
            ),
            LadderCreationTickerList(
              ssId: 295,
              ssRegId: 721,
              ssTickerId: 4036,
              ssTicker: "WIPRO",
              ssCurrentPrice: "4551.00",
              ssExchange: "BSE",
              ssCashAllocated: "333333.33",
              ladderDetails: [],
            )
          ],
          accountCashForNewLadders: "1000000.00",
        ));

    return value;
  }
}
