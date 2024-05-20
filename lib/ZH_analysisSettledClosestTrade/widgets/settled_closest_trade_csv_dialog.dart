import 'package:dozen_diamond/global/widgets/error_dialog.dart';
import 'package:provider/provider.dart';

import '../../ZH_analysisSettledClosestTrade/models/settled_closest_trade_csv_request.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../services/analysis_settled_closest_trade_rest_api_service.dart';

class SettledClosestTradeCsvDialog extends StatefulWidget {
  final String? stockName;
  SettledClosestTradeCsvDialog({super.key, required this.stockName});

  @override
  State<SettledClosestTradeCsvDialog> createState() =>
      _SettledClosestTradeCsvDialogState();
}

class _SettledClosestTradeCsvDialogState
    extends State<SettledClosestTradeCsvDialog> {
  ApiStateProvider? _apiStateProvider;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _apiStateProvider = Provider.of<ApiStateProvider>(context, listen: false);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        "Are you sure you want to download closest settled trade records in CSV for ${widget.stockName} ?",
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
      content: Container(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "* An email containing a CSV document will be sent to the registered email ID.",
              style: TextStyle(color: Colors.greenAccent),
            )
          ],
        ),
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
                  AnalysisSettledClosestTradeRestApiService()
                      .settledClosestTradeCsvRequest(
                          SettledClosestTradeCsvRequest(
                              stockName: widget.stockName))
                      .then((value) {
                    Fluttertoast.showToast(msg: value.msg!);
                  }).catchError((err) {
                    restApiErrorDialog(context,
                        error: err, apiState: _apiStateProvider!);
                  });
                },
                child: Text('OK', style: TextStyle(fontSize: 18)),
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
