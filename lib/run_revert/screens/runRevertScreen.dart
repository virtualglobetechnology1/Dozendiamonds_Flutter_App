import 'package:dozen_diamond/ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:dozen_diamond/run_revert/stateManagement/runRevertProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider_new.dart';
import '../../global/widgets/custom_container.dart';

class RunRevertScreen extends StatefulWidget {
  @override
  _RunRevertScreenState createState() => _RunRevertScreenState();
}

class _RunRevertScreenState extends State<RunRevertScreen> {
  @override
  Widget build(BuildContext context) {
    final runRevertProvider =
        Provider.of<RunRevertProvider>(context, listen: true);
    runRevertProvider.revertRunData =
        runRevertProvider.fetchRunIdResponse.data?.recentRun ?? [];
    int index = 0;
    double screenWidth = screenWidthRecognizer(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Stack(
            children: [
              Center(
                child: Container(
                  width: screenWidth,
                  child: Padding(
                      // padding: const EdgeInsets.only(top: 70.0, right: 8),
                      padding: const EdgeInsets.only(top: 55.0, right: 8),
                      child: SizedBox(
                          height: MediaQuery.of(context).size.height * 0.8,
                          child: SingleChildScrollView(
                            scrollDirection: Axis
                                .vertical, // Enables horizontal scrolling for large content
                            child: DataTable(
                              border: TableBorder.all(
                                  color: Colors
                                      .grey), // Optional: Adds border to table
                              headingRowColor: MaterialStateColor.resolveWith(
                                  (states) => Colors.blue.shade100),
                              columns: const [
                                DataColumn(
                                    label: Text('Run ID',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Start Date',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('End Date',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Ladder Count',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                              ],
                              rows: runRevertProvider.revertRunData.map((run) {
                                index++;
                                return DataRow(cells: [
                                  DataCell(Text(index.toString())),
                                  DataCell(Text(run.createdAt.toString())),
                                  DataCell(Text(run.updatedAt.toString())),
                                  DataCell(Text(run.ladderCount.toString())),
                                ]);
                              }).toList(),
                            ),
                          ))),

                  // child: Row(
                  //   children: [
                  //     // Dropdown Button
                  //     CustomContainer(
                  //       borderColor: Colors.white,
                  //       borderWidth: 1,
                  //       backgroundColor: Colors.transparent,
                  //       width: screenWidth - 110,
                  //       height: 40,
                  //       child: Padding(
                  //         padding: const EdgeInsets.only(left: 8.0, right: 8),
                  //         child: Text("Example"),
                  //       ),
                  //     ),
                  //     const SizedBox(
                  //         width: 16.0), // Spacing between dropdown and button
                  //     // Select Button
                  //     ElevatedButton(
                  //       onPressed: () {
                  //         if (runRevertProvider.selectedRunId != -1) {
                  //           _showConfirmationDialog(
                  //               context, runRevertProvider.selectedRunId);
                  //         } else {
                  //           ScaffoldMessenger.of(context).showSnackBar(
                  //             const SnackBar(
                  //               content:
                  //                   Text('Please select a run ID first.'),
                  //             ),
                  //           );
                  //         }
                  //       },
                  //       child: const Text(
                  //         'Select',
                  //         style: TextStyle(color: Colors.white),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                ),
              ),
              CustomHomeAppBarWithProviderNew(
                backButton: true,
                widthOfWidget: screenWidth,
                isForPop: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showConfirmationDialog(BuildContext context, int selectedRunId) {
    final runRevertProvider =
        Provider.of<RunRevertProvider>(context, listen: false);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.black,
          title: const Text(
            'Confirmation',
            style: TextStyle(color: Colors.white),
          ),
          content: Text(
            'Are you sure you want to revert to the $selectedRunId run?',
            style: const TextStyle(color: Colors.white),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                runRevertProvider.revertRunIdOfAUser();
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Selected: $selectedRunId'),
                  ),
                );
              },
              child: const Text('Confirm'),
            ),
          ],
        );
      },
    );
  }
}
