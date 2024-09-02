import 'package:dozen_diamond/screens/login_page.dart';
import 'package:flutter/material.dart';

Future<void> progressbar(BuildContext context) async {
  await showDialog(
    barrierDismissible: false,
    context: context,
    builder: (ctx) => const Center(
      child: CircularProgressIndicator(),
    ),
  );
}

Future<void> showCustomAlertDialogFromHelper(BuildContext context, String msg,
    [Function? action]) async {
  await showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: Colors.transparent,
        content: Container(
          padding: const EdgeInsets.only(
            top: 20,
            bottom: 10,
            left: 20,
            right: 20,
          ),
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(
              20,
            ),
            border: Border.all(
              color: Colors.white,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                msg,
                style: const TextStyle(
                  color: Colors.white,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              // PlanBuy()
                              builder: (context) => const LoginPage(),
                            ));
                        if (action != null) {
                          action();
                        }
                      },
                      child: const Text(
                        "Ok",
                        style: TextStyle(
                          color: Colors.cyan,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: const Text(
                        "Cancel",
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      );
    },
  );
}
