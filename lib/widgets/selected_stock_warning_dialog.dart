import 'package:flutter/material.dart';

class SelectedStockWarningDialog extends StatefulWidget {
  final String? warningMessage;
  const SelectedStockWarningDialog({super.key, this.warningMessage});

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
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              padding: EdgeInsets.zero,
              icon: Icon(
                Icons.close,
                color: Colors.red,
              )),
          Container(
            margin: EdgeInsets.only(left: 10, right: 10, bottom: 10),
            child: Text(
              widget.warningMessage ?? "Something went wrong",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ),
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
