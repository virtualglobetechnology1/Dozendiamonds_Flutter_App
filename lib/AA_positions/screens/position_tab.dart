import 'package:dozen_diamond/AA_positions/stateManagement/position_provider.dart';
import 'package:dozen_diamond/AB_Ladder/models/ladder_list_model.dart';
import 'package:dozen_diamond/AB_Ladder/stateManagement/ladder_provider.dart';
import 'package:dozen_diamond/ZZZZY_TradingMainPage/stateManagement/trade_main_provider.dart';
import 'package:dozen_diamond/global/widgets/error_dialog.dart';
import 'package:provider/provider.dart';

import '../../AA_positions/models/close_position_request.dart';
import 'package:flutter/material.dart';

import '../../global/services/num_formatting.dart';
import '../../AA_positions/models/get_all_position_response.dart';
import '../services/positions_rest_api_service.dart';

class PositionsTab extends StatefulWidget {
  final String? selectedTicker;
  const PositionsTab({super.key, this.selectedTicker});

  @override
  State<PositionsTab> createState() => _PositionsTabState();
}

class _PositionsTabState extends State<PositionsTab> {
  List<bool> activePositionVisible = [];
  bool isError = false;
  GetAllPositionResponse? getAllPositionResponse;
  PositionProvider? _positionProvider;
  ApiStateProvider? _apiStateProvider;
  TradeMainProvider? _tradeMainProvider;
  ClosePositionRequest? closePositionReq;
  LadderProvider? _ladderProvider;
  String? stockName;

  @override
  void initState() {
    super.initState();
    _positionProvider = Provider.of(context, listen: false);
    _tradeMainProvider = Provider.of(context, listen: false);
    _apiStateProvider = Provider.of(context, listen: false);
    _ladderProvider = Provider.of(context, listen: false);
    getPosition();
  }

  void getPosition() {
    _positionProvider!.fetchPositions().then((value) {
      if (value) {
        _apiStateProvider!.resetApiRetry();
      }
    }).catchError((err) {
      restApiErrorDialog(
        context,
        error: err,
        action: getPosition,
        apiState: _apiStateProvider!,
      );
    });
  }

  void closePositionRequest() async {
    await PositionRestApiService().closePosition(closePositionReq!).then((res) {
      if (res.status!) {
        _apiStateProvider!.resetApiRetry();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("$stockName position closed successfully"),
            ),
          );
        }
      }
    }).catchError((err) {
      restApiErrorDialog(
        context,
        error: err,
        action: closePositionRequest,
        apiState: _apiStateProvider!,
      );
    });
    _positionProvider!.fetchPositions();
  }

  Future<void> closePositionDialog(String? stock, int? quantity,
      String? totalReturn, ClosePositionRequest closePositnRequest) {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              'Close position for $stockName',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.blue,
              ),
            ),
            content: Text(
                'Are you sure you want to close postion for $stockName ? \nTotal return: $totalReturn \nTotal quantity: $quantity'),
            actions: [
              Row(
                children: [
                  SizedBox(
                    width: 5,
                  ),
                  Expanded(
                    child: ElevatedButton(
                        onPressed: () async {
                          closePositionReq = closePositnRequest;
                          stockName = stock;
                          Navigator.pop(context);
                          closePositionRequest();
                        },
                        child: Text('Proceed')),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text('Cancel'),
                      style: OutlinedButton.styleFrom(
                          side: BorderSide(
                        color: Colors.blue,
                      )),
                    ),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                ],
              )
            ],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(7),
              side: const BorderSide(
                color: Colors.white,
                width: 1,
              ),
            ),
            actionsAlignment: MainAxisAlignment.center,
            backgroundColor: const Color(0xFF15181F),
          );
        });
  }

  Widget positionUI({required Data position, required int index}) {
    double totalCashAllocated = 0;
    double cashSpentOnStock = 0.0;
    double avgPurchasePrice = 0.0;
    List<LadderListModel> value = _ladderProvider!.stockLadders
        .where((e) => e.stockName == position.posStockName)
        .toList();
    for (int i = 0; i < value[0].ladders.length; i++) {
      if (value[0].ladders[i].status == FilterOption.active) {
        totalCashAllocated += value[0].ladders[i].ladMaxPurchaseCashGain;
        cashSpentOnStock +=
            double.tryParse(value[0].ladders[i].ladCashGain ?? "0.0") ?? 0.0;
      }
    }
    int newIndex = index + 1;
    avgPurchasePrice = cashSpentOnStock / (position.posTotalBuyQty ?? 1);
    double? realizedProfit = double.parse(position.posTtlPL ?? "0.0");
    double? unrealizedProfit = (position.posTotalBuyQty ?? 0) *
            (double.tryParse(position.currentPrice ?? "0.0") ?? 0.0) +
        cashSpentOnStock;
    if (_tradeMainProvider!.selectedTickerForSimulation == "Select ticker" ||
        _tradeMainProvider!.selectedTickerForSimulation ==
            position.posStockName) {
      return InkWell(
        onTap: () {
          _positionProvider!.updatePositionBtnVisibilityAtIndex = index;
        },
        child: Container(
          padding:
              const EdgeInsets.only(left: 0, right: 0, bottom: 10, top: 10),
          margin:
              const EdgeInsets.only(left: 20, right: 20, bottom: 10, top: 0),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                width: 1,
                color: Colors.white54,
              ),
            ),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Text("$newIndex"),
                  const SizedBox(width: 5),
                  Expanded(
                    flex: 2,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "${position.posStockName}",
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                // fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Text(
                          "Quantity: ${position.posTotalBuyQty} Units",
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "Unrealized profit:",
                              ),
                              TextSpan(
                                text: " ${numToCurrency(unrealizedProfit)}",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: unrealizedProfit == 0
                                      ? Colors.white
                                      : unrealizedProfit > 0
                                          ? Colors.green
                                          : Colors.red,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "Realized profit:",
                              ),
                              TextSpan(
                                text: " ${numToCurrency(realizedProfit)}",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: unrealizedProfit == 0
                                      ? Colors.white
                                      : unrealizedProfit > 0
                                          ? Colors.green
                                          : Colors.red,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ),
                        Text(
                          "Average purchase price: ${numToCurrency(-avgPurchasePrice)}",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                        Text(
                          "Cash spent: ${numToCurrency(-cashSpentOnStock)}",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                        Text(
                          "Cash allocated: ${numToCurrency(totalCashAllocated)}",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Container(
                      margin: const EdgeInsets.only(
                        left: 0,
                        bottom: 5,
                        top: 10,
                      ),
                      child:
                          Provider.of<TradeMainProvider>(context, listen: false)
                                      .tradingOptions ==
                                  TradingOptions
                                      .simulationTradingWithSimulatedPrices
                              ? Text(
                                  "${position.currentPrice}\nSimulated price",
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.normal,
                                  ),
                                  textAlign: TextAlign.end,
                                )
                              : Text(
                                  "${position.currentPrice}\nCurrent price",
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.normal,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                    ),
                  ),
                ],
              ),
              Visibility(
                  visible: _positionProvider!.positionVisible[index],
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            _positionProvider!
                                .updatePositionBtnVisibilityAtIndex = index;
                            ClosePositionRequest closePositionReq =
                                ClosePositionRequest(
                                    posId: position.posId.toString(),
                                    posLadName: position.posLadName,
                                    posStockName: position.posStockName);
                            closePositionDialog(
                              position.posStockName,
                              position.posTotalBuyQty,
                              position.totalReturn,
                              closePositionReq,
                            );
                          },
                          child: Text(
                            'Close position',
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            _positionProvider!
                                .disableVisibilityPositionBtnAtIndex = index;
                          },
                          child: Text(
                            'Cancel',
                            style: TextStyle(color: Colors.blue),
                          ),
                          style: OutlinedButton.styleFrom(
                              side: BorderSide(
                            color: Colors.blue,
                          )),
                        ),
                      ),
                    ],
                  )),
            ],
          ),
        ),
        splashColor: Colors.transparent,
      );
    } else {
      return Container();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PositionProvider>(builder: (_, state, __) {
      return state.isLoading
          ? Center(
              child: const CircularProgressIndicator(),
            )
          : state.positions!.data!.isEmpty
              ? Center(
                  child: Text(
                    "No positions",
                    style: TextStyle(fontSize: 18),
                  ),
                )
              : ListView.builder(
                  itemBuilder: (context, index) {
                    return positionUI(
                      position: state.positions!.data![index],
                      index: index,
                    );
                  },
                  itemCount: state.positions?.data?.length ?? 0,
                );
    });
  }
}
