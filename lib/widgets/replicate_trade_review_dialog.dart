import 'package:dozen_diamond/Provider/api_data_provider.dart';
import 'package:dozen_diamond/models/api_models/replicate_trade_request.dart';
import 'package:dozen_diamond/widgets/bottom_nav_bar.dart';
import 'package:flutter/material.dart';

class ReplicateTradeReviewDialog extends StatefulWidget {
  final String? stockName;
  final int? tradeUnit;
  final int? tradeId;
  final int? totalPositionAfterAction;
  final double? tradeExecutionPrice;
  ReplicateTradeReviewDialog({
    super.key,
    required this.stockName,
    required this.tradeUnit,
    required this.tradeExecutionPrice,
    required this.tradeId,
    required this.totalPositionAfterAction,
  });

  @override
  State<ReplicateTradeReviewDialog> createState() =>
      _ReplicateTradeReviewDialogState();
}

class _ReplicateTradeReviewDialogState
    extends State<ReplicateTradeReviewDialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        "Replicate trade confirmation",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.orangeAccent,
          fontWeight: FontWeight.w500,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                  child: Text("${widget.stockName} after replicating trade")),
              Expanded(
                child: Text(
                  "${widget.totalPositionAfterAction} units",
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          )
        ],
      ),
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
                      .replicateTrade(ReplicateTradeRequest(
                          tradeId: widget.tradeId,
                          tradeExePrice:
                              (widget.tradeExecutionPrice).toString(),
                          tradeUnit: widget.tradeUnit))
                      .then((res) {
                    if (res.status!) {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                              "${widget.stockName} buy open order placed successfully at ${widget.tradeExecutionPrice} for ${widget.tradeUnit} units"),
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
                    } else {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(content: Text("${res.msg}")));
                    }
                  });
                },
                child: Text('Proceed'),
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
