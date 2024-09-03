import 'package:flutter/material.dart';

class SelectAccountConfirmDialog extends StatefulWidget {
  final Map accountDetails;
  SelectAccountConfirmDialog({super.key, required this.accountDetails});

  @override
  State<SelectAccountConfirmDialog> createState() =>
      _SelectAccountConfirmDialogState();
}

class _SelectAccountConfirmDialogState
    extends State<SelectAccountConfirmDialog> {
  bool? keepAccountLogin = true;

  void _updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        "Account details",
        textAlign: TextAlign.start,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(child: Text("Account name:")),
                Expanded(child: Text(widget.accountDetails["Account name"])),
              ],
            ),
            SizedBox(
              height: 22,
            ),
            Row(
              children: [
                Expanded(child: Text("Account type:")),
                Expanded(child: Text(widget.accountDetails["Account type"]))
              ],
            ),
            SizedBox(
              height: 10,
            ),
            Row(
              children: [
                Expanded(child: Text("Keep me logged in")),
                Expanded(
                  child: Checkbox(
                      fillColor: MaterialStateColor.resolveWith(
                          (states) => Colors.blue),
                      value: keepAccountLogin,
                      onChanged: (bool? value) {
                        keepAccountLogin = value;
                        _updateState();
                      }),
                ),
              ],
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
                },
                child: Text('Continue', style: TextStyle(fontSize: 18)),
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
