import 'package:dozen_diamond/ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:dozen_diamond/run_revert/stateManagement/runRevertProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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
    final dropdownItems =
        runRevertProvider.fetchRunIdResponse.data?.recentRun ?? [];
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
                    padding: const EdgeInsets.only(top: 70.0, right: 8),
                    child: Row(
                      children: [
                        // Dropdown Button
                        CustomContainer(
                          borderColor: Colors.white,
                          borderWidth: 1,
                          backgroundColor: Colors.transparent,
                          width: screenWidth - 110,
                          height: 40,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8.0, right: 8),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<int>(
                                dropdownColor: Colors.black,
                                value: runRevertProvider.selectedRunId == -1
                                    ? null
                                    : runRevertProvider.selectedRunId,
                                hint: Text(
                                  (dropdownItems.isNotEmpty)
                                      ? 'Select the run id'
                                      : 'No previous run found',
                                  style: TextStyle(color: Colors.white),
                                ),
                                onChanged: (int? newValue) {
                                  if (newValue != null) {
                                    runRevertProvider.selectedRunId = newValue;
                                  }
                                },
                                items: dropdownItems
                                    .map<DropdownMenuItem<int>>((int value) {
                                  return DropdownMenuItem<int>(
                                    value: value,
                                    child: Text(
                                      value.toString(),
                                      style:
                                          const TextStyle(color: Colors.white),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                            width: 16.0), // Spacing between dropdown and button
                        // Select Button
                        ElevatedButton(
                          onPressed: () {
                            if (runRevertProvider.selectedRunId != -1) {
                              _showConfirmationDialog(
                                  context, runRevertProvider.selectedRunId);
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content:
                                      Text('Please select a run ID first.'),
                                ),
                              );
                            }
                          },
                          child: const Text(
                            'Select',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              CustomHomeAppBarWithProvider(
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

  // Function to show the confirmation dialog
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
                Navigator.of(context).pop(); // Close the dialog
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                runRevertProvider.revertRunIdOfAUser();
                Navigator.of(context).pop(); // Close the dialog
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
