import 'package:dozen_diamond/Settings/services/settings_rest_api_service.dart';
import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZB_accountInfoBar/widgets/custom_home_app_bar.dart';
import 'package:dozen_diamond/global/stateManagement/trading_status_provider.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class SwitchTradesOptions extends StatefulWidget {
  const SwitchTradesOptions({super.key});

  @override
  State<SwitchTradesOptions> createState() => _SwitchTradesOptionsState();
}

class _SwitchTradesOptionsState extends State<SwitchTradesOptions> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Provider.of<TradingStatusProvider>(context, listen: false)
        .fetchTradingStatus();
  }

  Widget simulationSwitch(
      String title, bool setBoolean, List<bool> otherBooleans) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(fontSize: 18)),
        Switch(
          value: setBoolean,
          onChanged: (value1) => {
            print("Onchanged is herring and value 1 is $value1"),
            if (value1) {},
            setState(() {
              setBoolean = value1;
              otherBooleans.fillRange(0, 2, false);
            })
          },
          activeColor: Colors.blue,
        ),
      ],
    );
  }

  Widget showConfirmationDialog(int indexValue, String message) {
    return AlertDialog(
      backgroundColor: const Color(0xFF15181F),
      title: const Text("Are you sure"),
      content: Text("Are You sure, you want to switch to $message"),
      actions: [
        Consumer<TradingStatusProvider>(builder: (context, value, child) {
          return ElevatedButton(
            child: const Text("Confirm"),
            onPressed: () {
              if (indexValue == 0) {
                value.simulationTradingValue = false;
                value.simulationTradingValueWithRealValue = false;
                value.realMarketValue = true;
              } else if (indexValue == 1) {
                value.simulationTradingValue = true;
                value.simulationTradingValueWithRealValue = false;
                value.realMarketValue = false;
              } else {
                value.simulationTradingValue = false;
                value.simulationTradingValueWithRealValue = true;
                value.realMarketValue = false;
              }
              Provider.of<TradingStatusProvider>(context, listen: false)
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

  Widget showWarningDialog(String message) {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Consumer<TradingStatusProvider>(builder: (context, value, child) {
              if (value.realMarketValue == false &&
                  value.simulationTradingValue &&
                  value.simulationTradingValueWithRealValue) {
                return Center(child: CircularProgressIndicator());
              } else {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 60.0),
                      child: Container(
                        // decoration: BoxDecoration(color: Colors.amber),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Consumer<TradingStatusProvider>(
                              builder: (context, value, child) {
                            return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Select your Trading option",
                                      style: TextStyle(fontSize: 30)),
                                  SizedBox(height: 20),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text("Real Time Trading",
                                            style: TextStyle(fontSize: 18)),
                                      ),
                                      Switch(
                                        value: value.realMarketValue ?? false,
                                        onChanged: (value1) => {
                                          Fluttertoast.showToast(
                                              msg:
                                                  "Real Market trading is currently locked")
                                          // if (value1)
                                          //   {
                                          //     showDialog(
                                          //       context: context,
                                          //       builder: (context) {
                                          //         return showConfirmationDialog(
                                          //             0, "Real Time Trading");
                                          //       },
                                          //     ),
                                          //   }
                                          // else
                                          //   {
                                          //     showDialog(
                                          //         context: context,
                                          //         builder: (context) {
                                          //           return showWarningDialog(
                                          //               "Real Time Trading");
                                          //         })
                                          //   },
                                        },
                                        activeColor: Colors.blue,
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                            "Simulation Trading with Simulated values",
                                            style: TextStyle(fontSize: 18)),
                                      ),
                                      Switch(
                                        value: value.simulationTradingValue ??
                                            false,
                                        onChanged: (value1) => {
                                          if (value1)
                                            {
                                              showDialog(
                                                context: context,
                                                builder: (context) {
                                                  return showConfirmationDialog(
                                                      1,
                                                      "Simulation Trading with Simulated Values");
                                                },
                                              ),
                                            }
                                          else
                                            {
                                              showDialog(
                                                  context: context,
                                                  builder: (context) {
                                                    return showWarningDialog(
                                                        "Simulation Trading with Simulated Values");
                                                  })
                                            },
                                        },
                                        activeColor: Colors.blue,
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                            "Simulation Trading with Real Time values",
                                            style: TextStyle(fontSize: 18)),
                                      ),
                                      Switch(
                                        value: value
                                                .simulationTradingValueWithRealValue ??
                                            false,
                                        onChanged: (value1) => {
                                          if (value1)
                                            {
                                              showDialog(
                                                context: context,
                                                builder: (context) {
                                                  return showConfirmationDialog(
                                                      2,
                                                      "Simulation Trading with Real Values");
                                                },
                                              ),
                                            }
                                          else
                                            {
                                              showDialog(
                                                  context: context,
                                                  builder: (context) {
                                                    return showWarningDialog(
                                                        "Simulation Trading with Real Values");
                                                  })
                                            },
                                        },
                                        activeColor: Colors.blue,
                                      ),
                                    ],
                                  ),
                                ]);
                          }),
                        ),
                      ),
                    ),
                  ],
                );
              }
            }),
            CustomHomePageAppBar(
              backButton: true,
              leadingAction: () {},
            )
          ],
        ),
      ),
    );
  }
}
