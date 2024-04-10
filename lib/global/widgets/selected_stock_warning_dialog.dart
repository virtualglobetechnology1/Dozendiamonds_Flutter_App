import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZI_Search/models/delete_user_stocks_draft_request.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:dozen_diamond/ZI_Search/services/search_rest_api_service.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SelectedStockWarningDialog extends StatefulWidget {
  final String? warningMessage;
  final List<String>? ladderName;
  final String? stockName;
  final bool? isForWarning;
  final int? symId;
  const SelectedStockWarningDialog(
      {super.key,
      this.warningMessage,
      this.ladderName,
      this.stockName,
      this.isForWarning,
      this.symId});

  @override
  State<SelectedStockWarningDialog> createState() =>
      _SelectedStockWarningDialogState();
}

class _SelectedStockWarningDialogState
    extends State<SelectedStockWarningDialog> {
  Future<void> _deleteLaddersAndStock() async {
    final pref = await SharedPreferences.getInstance();

    await SearchRestApiService()
        .deleteUserStocksDraftList(DeleteUserStocksDraftRequest(
          forceDelete: true,
          regId: pref.getInt("reg_id").toString(),
          stockList: [widget.symId!],
        ))
        .then((value) => {
              print("deleteLaddersAndStock message ${value!.message}"),
            });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(builder: (context, value, child) {
      return AlertDialog(
        contentPadding:
            EdgeInsets.only(top: 0, left: 20, right: 20, bottom: 10),
        title: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // IconButton(
            //     onPressed: () {
            //       Navigator.pop(context);
            //     },
            //     padding: EdgeInsets.zero,
            //     icon: Icon(
            //       Icons.close,
            //       color: Colors.red,
            //     )),
            Padding(
              padding: const EdgeInsets.only(top: 15.0),
              child: Container(
                // margin: EdgeInsets.only(left: 10, right: 10, bottom: 10),
                child: Text(
                  widget.warningMessage ?? "Something went wrong",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 17),
                ),
              ),
            ),
            SizedBox(
              height: 30,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (String ladder in widget.ladderName ?? [])
                    Text(
                      ladder,
                      style: TextStyle(fontSize: 17),
                    ),
                ],
              ),
            ),

            SizedBox(height: 10),

            Row(
              mainAxisAlignment: widget.isForWarning ?? false
                  ? MainAxisAlignment.spaceBetween
                  : MainAxisAlignment.center,
              children: widget.isForWarning ?? false
                  ? [
                      Padding(
                        padding: EdgeInsets.only(left: 15.0, bottom: 10.0),
                        child: Row(
                          children: [
                            ElevatedButton(
                                style: ButtonStyle(
                                    backgroundColor:
                                        MaterialStatePropertyAll(Colors.red)),
                                onPressed: () {
                                  Fluttertoast.showToast(msg: "Locked Feature");
                                  // Navigator.pop(context);
                                },
                                child: Text("De-Active all the ladders")),
                            SizedBox(
                              width: 40,
                            ),
                            ElevatedButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: Text("Back"))
                          ],
                        ),
                      ),
                    ]
                  : [
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: ElevatedButton.icon(
                              onPressed: () {
                                _deleteLaddersAndStock();

                                Fluttertoast.showToast(
                                    msg: "Stock Deleted Successfully");
                                setState(() {
                                  Navigator.pop(context);
                                });
                              },
                              style: ButtonStyle(
                                  backgroundColor:
                                      MaterialStateProperty.all(Colors.red)),
                              icon: Icon(Icons.delete),
                              label: Text("Delete ${widget.stockName}")),
                        ),
                      ),
                    ],
            )
          ],
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(7),
          side: BorderSide(
            color: value.defaultTheme ? Colors.black : Colors.white,
            width: 1,
          ),
        ),
        actionsAlignment: MainAxisAlignment.center,
        backgroundColor:
            value.defaultTheme ? Color(0xFFF6F1EE) : const Color(0xFF15181F),
        titlePadding: EdgeInsets.zero,
      );
    });
  }
}
