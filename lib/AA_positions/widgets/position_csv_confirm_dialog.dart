import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../ZY_backendConnection/stateManagement/api_data_provider.dart';
import '../services/positions_rest_api_service.dart';

class PositionCsvConfirmDialog extends StatefulWidget {
  const PositionCsvConfirmDialog({super.key});

  @override
  State<PositionCsvConfirmDialog> createState() =>
      _PositionCsvConfirmDialogState();
}

class _PositionCsvConfirmDialogState extends State<PositionCsvConfirmDialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        "Are you sure you want to download position records ?",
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
                  PositionRestApiService()
                      .userPositonDownloadCsv()
                      .then((value) {
                    Fluttertoast.showToast(msg: value!.msg!);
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
