import 'package:flutter/material.dart';

import '../screens/sector_wise_stock_dialog.dart';

class FilterDialogBox extends StatefulWidget {
  final BuildContext activityContext;

  final Function updateIndex;
  const FilterDialogBox(
      {Key? key, required this.activityContext, required this.updateIndex})
      : super(key: key);

  @override
  State<FilterDialogBox> createState() => _FilterDialogBoxState();
}

class _FilterDialogBoxState extends State<FilterDialogBox> {
  final List<String> filterList = [
    "Select stocks by sector",
    "Select stocks by Name/Ticker",
    "Top gainers",
    "Top losers"
  ];

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: const Color(0xff1c1c1c),
      child: Container(
        padding: const EdgeInsets.only(bottom: 5),
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xff1c1c1c),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.white54,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  icon: Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                  ),
                ),
                Container(
                  margin: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 10,
                  ),
                  child: const Text(
                    "Filters",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: filterList
                  .map(
                    (e) => Column(
                      children: [
                        Container(
                          margin: EdgeInsets.zero,
                          // shape: RoundedRectangleBorder(
                          //   borderRadius: BorderRadius.circular(
                          //     0,
                          //   ),
                          // ),
                          // elevation: 20,
                          color: Colors.transparent,
                          child: ListTile(
                            dense: true,
                            trailing: const Icon(
                              Icons.arrow_forward_ios_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                            title: Text(
                              e,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 16),
                            ),
                            onTap: () async {
                              if (e == "Select Individual Stocks") {
                                Navigator.of(context).pop();
                              } else {
                                var testpanda = await showDialog(
                                  context: context,
                                  builder: (ctx) => SectorWiseStockListDialog(
                                      updateIndex: widget.updateIndex,
                                      activityContext: widget.activityContext),
                                );
                                // Navigator.of(context).pop(testpanda);
                                Navigator.pop(context);
                                print("testpanda$testpanda");
                              }
                            },
                          ),
                        ),
                        // const Padding(
                        //   padding: EdgeInsets.symmetric(horizontal: 8.0),
                        //   child: Divider(
                        //     color: Colors.transparent,
                        //     height: 3,
                        //     thickness: 0.5,
                        //   ),
                        // ),
                        const SizedBox(
                          height: 0,
                        ),
                      ],
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
