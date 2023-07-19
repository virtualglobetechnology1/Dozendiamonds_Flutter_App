import 'package:flutter/material.dart';

import '../models/main_page_models.dart';

class CustomAlertDialog1 extends StatefulWidget {
  const CustomAlertDialog1({
    Key? key,
    required this.mainPageModels,
  }) : super(key: key);

  final MainPageModels mainPageModels;

  @override
  State<CustomAlertDialog1> createState() => _CustomAlertDialog1State();
}

class _CustomAlertDialog1State extends State<CustomAlertDialog1> {
  final textEditingController = TextEditingController();
  bool isChecked = false;
  final textEditingController1 = TextEditingController();
  final textEditingController2 = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(7),
        side: const BorderSide(
          color: Colors.white,
          width: 1,
        ),
      ),
      actionsAlignment: MainAxisAlignment.center,
      backgroundColor: const Color(0xFF15181F),
      actions: [
        Row(
          children: [
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 5),
                child: ElevatedButton(
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    side: const BorderSide(
                      color: Color(0xFF0099CC),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text('Cancel'),
                ),
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 5),
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    side: const BorderSide(
                      color: Color(0xFF0099CC),
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text(
                    'Submit',
                    style: TextStyle(color: Color(0xFF0099CC)),
                  ),
                ),
              ),
            )
          ],
        ),
      ],
      title: const Center(
        child: Text(
          "Close Trade",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      content: StatefulBuilder(
        builder:
            (BuildContext context, void Function(void Function()) setState) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Close trade: 2,550 units",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
              const Text(
                "INR",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
              const Text(
                "(Opened at 0.68898)?",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20.0, top: 20),
                child: Align(
                  alignment: Alignment.center,
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.7,
                    child: Theme(
                      data: ThemeData(unselectedWidgetColor: Colors.white),
                      child: CheckboxListTile(
                        controlAffinity: ListTileControlAffinity.leading,
                        value: isChecked,
                        title: const Text(
                          "Repurchase after sale?",
                          style: TextStyle(color: Colors.white),
                        ),
                        onChanged: (value) {
                          setState(() {
                            isChecked = !isChecked;
                          });
                          textEditingController.text =
                              widget.mainPageModels.units.toString();
                          textEditingController1.text =
                              widget.mainPageModels.value2.toString();
                        },
                      ),
                    ),
                  ),
                ),
              ),
              if (isChecked) ...[
                const SizedBox(
                  height: 20,
                ),
                TextField(
                  style: const TextStyle(color: Colors.white),
                  controller: textEditingController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 10),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 0.7,
                        color: Colors.white,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Colors.white,
                      ),
                    ),
                    label: Text(
                      "Repurchase Size",
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                    hintStyle: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 25,
                ),
                TextField(
                  style: const TextStyle(color: Colors.white),
                  controller: textEditingController1,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 10),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 0.7,
                        color: Colors.white,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Colors.white,
                      ),
                    ),
                    label: Text(
                      "Repurchase Price",
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                    hintStyle: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ]
            ],
          );
        },
      ),
    );
  }
}
