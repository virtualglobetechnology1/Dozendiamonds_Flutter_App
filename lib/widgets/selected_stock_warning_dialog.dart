import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class SelectedStockWarningDialog extends StatefulWidget {
  final String? warningMessage;
  final List<String>? ladderName;
  const SelectedStockWarningDialog(
      {super.key, this.warningMessage, this.ladderName});

  @override
  State<SelectedStockWarningDialog> createState() =>
      _SelectedStockWarningDialogState();
}

class _SelectedStockWarningDialogState
    extends State<SelectedStockWarningDialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: EdgeInsets.only(top: 0, left: 20, right: 20, bottom: 10),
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
              margin: widget.ladderName == null
                  ? EdgeInsets.only(left: 20, right: 10, bottom: 10)
                  : null,
              // margin: EdgeInsets.only(left: 10, right: 10, bottom: 10),
              child: Text(
                widget.warningMessage ?? "Something went wrong",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontSize: 17),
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
                    style: TextStyle(color: Colors.white, fontSize: 17),
                  ),
              ],
            ),
          ),

          SizedBox(height: 10),
          Center(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: ElevatedButton.icon(
                  onPressed: () {
                    Fluttertoast.showToast(
                        msg: "These feature will be unlocked soon");
                  },
                  style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(Colors.red)),
                  icon: Icon(Icons.delete),
                  label: Text("Delete Stock Name")),
            ),
          )
        ],
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(7),
        side: const BorderSide(
          color: Colors.white,
          width: 1,
        ),
      ),
      actionsAlignment: MainAxisAlignment.center,
      backgroundColor: const Color(0xFF15181F),
      titlePadding: EdgeInsets.zero,
    );
  }
}
