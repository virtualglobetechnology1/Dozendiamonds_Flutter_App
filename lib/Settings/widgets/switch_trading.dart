import 'package:dozen_diamond/ZZZZY_TradingMainPage/stateManagement/trade_main_provider.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import '../../global/stateManagement/app_config_provider.dart';

Widget showConfirmationDialog(
    int indexValue, String message, BuildContext context) {
  return AlertDialog(
    backgroundColor: const Color(0xFF15181F),
    title: const Text("Are you sure"),
    content: Text("Are You sure, you want to switch to $message"),
    actions: [
      Consumer<TradeMainProvider>(builder: (context, value, child) {
        return ElevatedButton(
          child: const Text("Confirm"),
          onPressed: () {
            if (indexValue == 0) {
              value.tradingOptions =
                  TradingOptions.simulationTradingWithSimulatedPrices;
            } else if (indexValue == 1) {
              value.tradingOptions =
                  TradingOptions.simulationTradingWithRealValues;
            } else {
              value.tradingOptions = TradingOptions.tradingWithRealCash;
            }
            Provider.of<TradeMainProvider>(context, listen: false)
                .switchingTradeMode(indexValue);

            Navigator.pop(context);
          },
        );
      }),
      ElevatedButton(
        child: const Text("Cancel"),
        onPressed: () {
          Navigator.pop(context);
        },
      )
    ],
  );
}

Widget showWarningDialog(String message, BuildContext context) {
  return AlertDialog(
    backgroundColor: const Color(0xFF15181F),
    title: Text("Attention", style: TextStyle(color: Colors.red)),
    content: Text(
        "To Turn off $message, you need to activate any other Trading options"),
    actions: [
      ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text("Back")),
    ],
  );
}

Widget switchTarding() {
  return Consumer<TradeMainProvider>(builder: (context, value, child) {
    AppConfigProvider appConfigProvider =
        Provider.of<AppConfigProvider>(context, listen: true);
    if (value.tradingOptions == null) {
      return Center(child: CircularProgressIndicator());
    } else {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 5.0),
            child: Container(
              // decoration: BoxDecoration(color: Colors.amber),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text("Simulation (Paper trading)",
                              style: TextStyle(fontSize: 16)),
                        ),
                        Switch(
                          value: value.tradingOptions ==
                                  TradingOptions
                                      .simulationTradingWithSimulatedPrices
                              ? true
                              : false,
                          onChanged: (value1) => {
                            if (value1)
                              {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return showConfirmationDialog(0,
                                        "Simulation (Paper trading)", context);
                                  },
                                ),
                              }
                            else
                              {
                                showDialog(
                                    context: context,
                                    builder: (context) {
                                      return showWarningDialog(
                                          "Simulation (Paper trading)",
                                          context);
                                    })
                              },
                          },
                          inactiveTrackColor: Colors.grey,
                          inactiveThumbColor: Colors.white,
                          activeColor: const Color(0xFF0099CC),
                        ),
                      ],
                    ),
                    // SizedBox(
                    //   height: 5,
                    // ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text("Real time (Paper trading)",
                              style: TextStyle(fontSize: 16)),
                        ),
                        Switch(
                          value: value.tradingOptions ==
                                  TradingOptions.simulationTradingWithRealValues
                              ? true
                              : false,
                          onChanged: (value1) => {
                            if (value1)
                              {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return showConfirmationDialog(1,
                                        "Real time (Paper trading)", context);
                                  },
                                ),
                              }
                            else
                              {
                                showDialog(
                                    context: context,
                                    builder: (context) {
                                      return showWarningDialog(
                                          "Real time (Paper trading)", context);
                                    })
                              },
                          },
                          inactiveTrackColor: Colors.grey,
                          inactiveThumbColor: Colors.white,
                          activeColor: const Color(0xFF0099CC),
                        ),
                      ],
                    ),

                    (appConfigProvider.appConfigData.data?.realTradingEnable !=
                            null)
                        ? (appConfigProvider
                                    .appConfigData.data?.realTradingEnable! ==
                                false)
                            ? Container()
                            : Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text("Real Trading",
                                        style: TextStyle(fontSize: 16)),
                                  ),
                                  Switch(
                                    value: value.tradingOptions ==
                                            TradingOptions.tradingWithRealCash
                                        ? true
                                        : false,
                                    onChanged: (value1) => {
                                      // Fluttertoast.showToast(
                                      //     msg: "Real Market trading is currently locked")
                                      if (value1)
                                        {
                                          showDialog(
                                            context: context,
                                            builder: (context) {
                                              return showConfirmationDialog(2,
                                                  "Real Time Trading", context);
                                            },
                                          ),
                                        }
                                      else
                                        {
                                          showDialog(
                                              context: context,
                                              builder: (context) {
                                                return showWarningDialog(
                                                    "Real Time Trading",
                                                    context);
                                              })
                                        },
                                    },
                                    inactiveTrackColor: Colors.grey,
                                    inactiveThumbColor: Colors.white,
                                    activeColor: const Color(0xFF0099CC),
                                  ),
                                ],
                              )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text("Real Trading",
                                    style: TextStyle(fontSize: 16)),
                              ),
                              Switch(
                                value: value.tradingOptions ==
                                        TradingOptions.paperCash
                                    ? true
                                    : false,
                                onChanged: (value1) => {
                                  // Fluttertoast.showToast(
                                  //     msg: "Real Market trading is currently locked")
                                  if (value1)
                                    {
                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return showConfirmationDialog(
                                              2, "Real Time Trading", context);
                                        },
                                      ),
                                    }
                                  else
                                    {
                                      showDialog(
                                          context: context,
                                          builder: (context) {
                                            return showWarningDialog(
                                                "Real Time Trading", context);
                                          })
                                    },
                                },
                                inactiveTrackColor: Colors.grey,
                                inactiveThumbColor: Colors.white,
                                activeColor: const Color(0xFF0099CC),
                              ),
                            ],
                          ),
                  ]),
            ),
          ),
        ],
      );
    }
  });
}
