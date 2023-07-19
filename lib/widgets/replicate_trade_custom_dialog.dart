import 'package:dozen_diamond/models/main_page_models.dart';
import 'package:flutter/material.dart';

class ReplicateTradeCustomDialog extends StatefulWidget {
  const ReplicateTradeCustomDialog({
    Key? key,
    required this.data,
    required this.replicateFunction,
  }) : super(key: key);

  final MainPageModels data;
  final Function replicateFunction;

  @override
  State<ReplicateTradeCustomDialog> createState() =>
      _ReplicateTradeCustomDialogState();
}

class _ReplicateTradeCustomDialogState
    extends State<ReplicateTradeCustomDialog> {
  final textEditingController = TextEditingController();

  @override
  void dispose() {
    textEditingController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    textEditingController.addListener(_printLatestValue);
  }

  void _printLatestValue() {
    print('replicatetrade $textEditingController');
  }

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
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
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
                    widget.data.units = int.parse(textEditingController.text);
                    widget.replicateFunction(widget.data);
                  },
                  child: const Text(
                    'Confirm',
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
          "Replicate Trade",
          style: TextStyle(
            color: Colors.deepPurpleAccent,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      content: StatefulBuilder(
        builder:
            (BuildContext context, void Function(void Function()) setState) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Are you sure you want to replicate the following trade",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                      child: Row(
                    children: [
                      Text(
                        widget.data.title,
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      SizedBox(
                        width: 40,
                        height: 30,
                        child: TextField(
                          style: const TextStyle(color: Colors.white),
                          controller: textEditingController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            contentPadding:
                                const EdgeInsets.symmetric(horizontal: 10),
                            enabledBorder: const OutlineInputBorder(
                              borderSide: BorderSide(
                                width: 0.7,
                                color: Colors.white,
                              ),
                            ),
                            focusedBorder: const OutlineInputBorder(
                              borderSide: BorderSide(
                                width: 1,
                                color: Colors.white,
                              ),
                            ),
                            hintText: widget.data.units.toString(),
                            hintStyle: const TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      const Text(
                        "UNITS",
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  )),
                  Container(
                    alignment: Alignment.topLeft,
                    child: Text(
                      widget.data.value1,
                      style: TextStyle(
                        fontSize: 20,
                        color: widget.data.trailingcolor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 5,
              ),
              Text(
                widget.data.subtitle,
                style: const TextStyle(
                  color: Colors.white,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.data.description1,
                    style: const TextStyle(
                      color: Colors.white,
                    ),
                  ),
                  Container(
                    alignment: Alignment.topLeft,
                    child: Text(
                      widget.data.value2,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                widget.data.description2,
                style: const TextStyle(
                  color: Colors.white,
                ),
              ),
              Text(
                widget.data.description3,
                style: const TextStyle(
                  color: Colors.white,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
