import 'package:dozen_diamond/Provider/api_data_provider.dart';
import 'package:dozen_diamond/models/api_models/reduce_trade_request.dart';
import 'package:dozen_diamond/widgets/bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:dozen_diamond/models/api_models/get_all_executed_trade_list_response.dart';

class ReduceTradeConfirmDialog extends StatefulWidget {
  final Data tradeData;
  final int? totalPositonAfterAction;
  final String? reduceOrderPrice;
  final int? reduceTradeUnit;
  final bool? limitOrder;
  ReduceTradeConfirmDialog(
      {super.key,
      required this.tradeData,
      required this.totalPositonAfterAction,
      required this.reduceOrderPrice,
      required this.reduceTradeUnit,
      required this.limitOrder});

  @override
  State<ReduceTradeConfirmDialog> createState() =>
      _ReduceTradeConfirmDialogState();
}

class _ReduceTradeConfirmDialogState extends State<ReduceTradeConfirmDialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: EdgeInsets.only(top: 16, left: 20, right: 20, bottom: 10),
      title: Text(
        "Reduce Trade",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.red,
        ),
      ),
      content: SingleChildScrollView(
          child: Column(
        children: [
          Row(
            children: [
              Expanded(
                  child: Text(
                      "${widget.tradeData.tradeStockName} after reducing trade")),
              Expanded(
                  child: Text(
                "${widget.totalPositonAfterAction}",
                textAlign: TextAlign.end,
              ))
            ],
          ),
        ],
      )),
      actions: [
        Row(
          children: [
            SizedBox(
              width: 5,
            ),
            Expanded(
              child: ElevatedButton(
                onPressed: () async {
                  ApiDataProvider()
                      .reduceTrade(ReduceTradeRequest(
                    tradeId: widget.tradeData.tradeId,
                    tradeOrderPrice: widget.reduceOrderPrice,
                    tradeUnit: widget.reduceTradeUnit,
                  ))
                      .then((value) {
                    if (value.status!) {
                      if (!widget.limitOrder!) {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                                "${widget.tradeData.tradeStockName}  ${widget.reduceTradeUnit} units sold successfully at ${widget.reduceOrderPrice}"),
                          ),
                        );
                        Navigator.of(context).pushReplacement(MaterialPageRoute(
                          builder: (context) => BottomNavigationbar(
                            enableBackButton: false,
                            enableMenuButton: true,
                            switchIndex: 3,
                            goToIndex: 0,
                          ),
                        ));
                      } else {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                                "Sell open order placed successfully for ${widget.tradeData.tradeStockName} at ${widget.reduceOrderPrice} for ${widget.reduceTradeUnit} units"),
                          ),
                        );
                        Navigator.of(context).pushReplacement(MaterialPageRoute(
                          builder: (context) => BottomNavigationbar(
                            enableBackButton: false,
                            enableMenuButton: true,
                            switchIndex: 3,
                            goToIndex: 1,
                          ),
                        ));
                      }
                    } else {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("${value.msg}"),
                        ),
                      );
                    }
                  });
                },
                child: Text('Proceed'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              ),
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
                  side: BorderSide(color: Colors.blue),
                ),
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
  }
}
