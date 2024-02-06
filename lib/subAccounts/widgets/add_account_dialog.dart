import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AddAccountDialog extends StatefulWidget {
  final Function addNewAccountService;
  AddAccountDialog({super.key, required this.addNewAccountService});

  @override
  State<AddAccountDialog> createState() => _AddAccountDialogState();
}

class _AddAccountDialogState extends State<AddAccountDialog> {
  TextEditingController accountNameController = TextEditingController();
  String? selectedAccountType = "Live trading account";

  void _updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  InputDecoration textFormFieldDecoration(String hintText) {
    return InputDecoration(
      errorMaxLines: 8,
      errorStyle: TextStyle(color: Colors.yellow, fontSize: 18),
      hintText: hintText,
      disabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.grey,
        ),
      ),
      hintStyle: TextStyle(color: Colors.grey),
      contentPadding: EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.red,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.red,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.white,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.white,
        ),
      ),
    );
  }

  MaterialStateColor accTypeRadioBtnColor() {
    return MaterialStateColor.resolveWith((states) {
      return Colors.blue;
    });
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
            Text("Account name"),
            SizedBox(
              height: 10,
            ),
            TextFormField(
                controller: accountNameController,
                keyboardType: TextInputType.text,
                maxLength: 30,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^[a-zA-Z0-9 ]+$'))
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter valid account name';
                  } else {
                    return null;
                  }
                },
                autovalidateMode: AutovalidateMode.onUserInteraction,
                decoration:
                    textFormFieldDecoration('Please enter account name')),
            Text("Account type"),
            Row(
              children: [
                Expanded(
                  child: RadioListTile(
                      fillColor: accTypeRadioBtnColor(),
                      title: Text("Live"),
                      value: "Live trading account",
                      groupValue: selectedAccountType,
                      onChanged: (String? value) {
                        selectedAccountType = value;
                        _updateState();
                      }),
                ),
                Expanded(
                  child: RadioListTile(
                      title: Text("Paper"),
                      value: "Paper trading account",
                      groupValue: selectedAccountType,
                      fillColor: accTypeRadioBtnColor(),
                      onChanged: (String? value) {
                        selectedAccountType = value;
                        _updateState();
                      }),
                ),
              ],
            ),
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
                  widget.addNewAccountService({
                    "Account type": selectedAccountType,
                    "Account name": accountNameController.text
                  });
                  Navigator.pop(context);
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
