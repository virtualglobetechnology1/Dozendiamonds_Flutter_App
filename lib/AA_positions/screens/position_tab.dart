import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:provider/provider.dart';

import '../../AA_positions/models/close_position_request.dart';
import '../../DD_navigation/widgets/bottom_nav_bar.dart';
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

  @override
  void initState() {
    super.initState();
    getAll();
  }

  void getAll() async {
    await PositionRestApiService().getAllPosition().then((res) {
      if (res?.status == true && res?.data != null) {
        if (res!.data!.isEmpty) {
          if (mounted) {
            setState(() {
              isError = true;
            });
          }
          return;
        }
      }
      setState(() {
        getAllPositionResponse = res;
      });
    });
  }

  Future<void> closePositionDialog(String? stockName, int? quantity,
      String? totalReturn, ClosePositionRequest closePositionReq) {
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
                          await PositionRestApiService()
                              .closePosition(closePositionReq)
                              .then((res) {
                            if (res.status!) {
                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                        "$stockName position closed successfully"),
                                  ),
                                );
                              }
                              Navigator.pop(context);
                            }
                          });
                          Navigator.of(context)
                              .pushReplacement(MaterialPageRoute(
                            builder: (context) => BottomNavigationbar(
                              enableBackButton: false,
                              enableMenuButton: true,
                              switchIndex: 3,
                              goToIndex: 0,
                            ),
                          ));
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

  Widget positionUI(int index) {
    double? totalPL =
        double.parse(getAllPositionResponse?.data?[index].posTtlPL ?? "0.0");
    return InkWell(
      onTap: () {
        setState(() {
          activePositionVisible[index] = !activePositionVisible[index];
          for (var i = 0; i < activePositionVisible.length; i++) {
            if (i != index) {
              activePositionVisible[i] = false;
            }
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.only(left: 0, right: 0, bottom: 10, top: 10),
        margin: const EdgeInsets.only(left: 20, right: 20, bottom: 10, top: 0),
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
                Expanded(
                  flex: 2,
                  child:
                      Consumer<ThemeProvider>(builder: (context, value, child) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            if (getAllPositionResponse?.status == true &&
                                getAllPositionResponse?.data != []) ...[
                              Text(
                                "${getAllPositionResponse?.data?[index].posStockName}",
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ]
                          ],
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Text(
                          "Quantity: ${getAllPositionResponse?.data?[index].posTotalBuyQty} UNITS",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                        totalPL >= 0
                            ? RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                        text: "Total P&L:",
                                        style: TextStyle(
                                            color: value.defaultTheme
                                                ? Colors.black
                                                : Colors.white)),
                                    TextSpan(
                                      text: " ${numToCurrency(totalPL ?? 0.0)}",
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: totalPL == 0
                                            ? value.defaultTheme
                                                ? Colors.black
                                                : Colors.white
                                            : Colors.green,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ],
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              )
                            : RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                        text: "Total P&L:",
                                        style: TextStyle(
                                            color: value.defaultTheme
                                                ? Colors.black
                                                : Colors.white)),
                                    TextSpan(
                                      text:
                                          " { ${numToCurrency(totalPL ?? 0.0)} }",
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Colors.red,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ],
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                              ),
                        Text(
                          "Average purchase cost: ${getAllPositionResponse?.data?[index].averagePurchaseCost}",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ],
                    );
                  }),
                ),
                Expanded(
                  flex: 1,
                  child: Container(
                    margin: const EdgeInsets.only(
                      left: 0,
                      bottom: 5,
                      top: 10,
                    ),
                    child: Text(
                      "${getAllPositionResponse?.data?[index].currentPrice}\nCurrent price",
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
                visible: activePositionVisible[index],
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            activePositionVisible[index] = false;
                          });
                          String? positionId = getAllPositionResponse
                              ?.data?[index].posId
                              .toString();
                          String? ladderName =
                              getAllPositionResponse?.data?[index].posLadName;
                          String? stockName =
                              getAllPositionResponse?.data?[index].posStockName;
                          ClosePositionRequest closePositionReq =
                              ClosePositionRequest(
                                  posId: positionId,
                                  posLadName: ladderName,
                                  posStockName: stockName);
                          closePositionDialog(
                              getAllPositionResponse?.data?[index].posStockName,
                              getAllPositionResponse
                                  ?.data?[index].posTotalBuyQty,
                              getAllPositionResponse?.data?[index].totalReturn,
                              closePositionReq);
                        },
                        child: Text(
                          'Close position',
                          // style: TextStyle(color: Colors.red),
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
                          setState(() {
                            activePositionVisible[index] = false;
                          });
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
  }

  @override
  Widget build(BuildContext context) {
    return getAllPositionResponse?.data?.isEmpty ?? true
        ? Center(
            child: isError
                ? const Text("No open position")
                : const CircularProgressIndicator(),
          )
        : ListView.builder(
            itemBuilder: (context, index) {
              if (activePositionVisible.length <
                  getAllPositionResponse!.data!.length) {
                activePositionVisible.add(false);
              }
              return widget.selectedTicker == null ||
                      getAllPositionResponse?.data?[index].posStockName ==
                          widget.selectedTicker
                  ? positionUI(index)
                  : Container();
            },
            // separatorBuilder: (context, index) {
            //   return const Divider(
            //     thickness: 1,
            //     color: Colors.white54,
            //     indent: 15,
            //     endIndent: 15,
            //   );
            // },
            itemCount: getAllPositionResponse?.data?.length ?? 0,
          );
  }
}
