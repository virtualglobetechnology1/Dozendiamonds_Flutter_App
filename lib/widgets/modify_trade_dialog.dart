import 'package:dozen_diamond/screens/new_screens/modify_trade.dart';
import 'package:flutter/material.dart';
import '../../models/api_models/get_all_executed_trade_list_response.dart';

class ModifyTradeDialog extends StatefulWidget {
  final Data tradeData;
  ModifyTradeDialog({super.key, required this.tradeData});

  @override
  State<ModifyTradeDialog> createState() => _ModifyTradeDialogState();
}

class _ModifyTradeDialogState extends State<ModifyTradeDialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        "Are you sure you want to modify trade for ${widget.tradeData.tradeStockName} ?",
      ),
      content: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Row(
            children: [
              Expanded(child: Text("Trade unit")),
              Expanded(
                  child: Text(
                "${widget.tradeData.tradeUnit} units",
                textAlign: TextAlign.end,
              ))
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            children: [
              Expanded(child: Text("Trade execution price")),
              Expanded(
                  child: Text(
                "${widget.tradeData.tradeExePrice}",
                textAlign: TextAlign.end,
              ))
            ],
          ),
        ]),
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
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    return const ModifyTrade();
                  }));
                },
                child: Text('Proceed', style: TextStyle(fontSize: 18)),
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
                child: Text('Cancel', style: TextStyle(fontSize: 18)),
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
