import 'package:flutter/material.dart';

class ReviewAllocateAmountWarningDialog extends StatefulWidget {
  const ReviewAllocateAmountWarningDialog({super.key});

  @override
  State<ReviewAllocateAmountWarningDialog> createState() =>
      _ReviewAllocateAmountWarningDialogState();
}

class _ReviewAllocateAmountWarningDialogState
    extends State<ReviewAllocateAmountWarningDialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
          "Sum total of entered amount is greater than total cash available."),
      actions: [
        Row(
          children: [
            SizedBox(
              width: 5,
            ),
            Expanded(
              child: TextButton(
                onPressed: () async {
                  Navigator.pop(context);
                },
                child: Text('OK', style: TextStyle(fontSize: 18)),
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
