import 'dart:async';

import 'package:dozen_diamond/global/constants/shared_preferences_manager.dart';
import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../ZZZZ_main/mainFile/main.dart';

class ReminderService {
  static final ReminderService _instance = ReminderService._internal();
  factory ReminderService() => _instance;
  ReminderService._internal();

  Timer? _reminderTimer;
  DateTime? _reminderTime; // Format: "HH:mm"

  String? _reminderMessage;

  void start() async {

    await _loadReminderTime();
    _startReminderChecker();
  }

  Future<void> _loadReminderTime() async {
    print("inside _loadReminderTime");
    // final prefs = await SharedPreferences.getInstance();
    // _reminderTime = prefs.getString("reminder_time");
    final dateStr = await SharedPreferenceManager.getReminderTime();
    _reminderMessage = await SharedPreferenceManager.getReminderMessage();
    if (dateStr != null) {
      _reminderTime = DateTime.tryParse(dateStr);
    }
  }

  Future<void> saveReminderDateTime(DateTime dateTime, String message) async {
    // final prefs = await SharedPreferences.getInstance();
    // await prefs.setString("reminder_datetime", dateTime.toIso8601String());
    // await prefs.setString("reminder_message", message);

    // _reminderDateTime = dateTime;
    // _message = message;
    // print("inside saveReminderTime");
    // // final prefs = await SharedPreferences.getInstance();
    // // await prefs.setString("reminder_time", time);
    SharedPreferenceManager.saveReminderTime(dateTime.toIso8601String());
    SharedPreferenceManager.saveReminderMessage(message);
    _reminderTime = dateTime;
    _reminderMessage = message;
  }

  void _startReminderChecker() {

    _reminderTimer?.cancel();
    _reminderTimer = Timer.periodic(Duration(seconds: 20), (timer) {
      if (_reminderTime != null) {
        final now = DateTime.now();

        // Compare to minute precision (date + time)
        if (now.year == _reminderTime!.year &&
            now.month == _reminderTime!.month &&
            now.day == _reminderTime!.day &&
            now.hour == _reminderTime!.hour &&
            now.minute == _reminderTime!.minute) {
          _showReminderDialog();

          // Clear reminder after showing (so it won't repeat)
          _clearReminder();
        }
      }
    });

    // print("inside _startReminderChecker");
    // _reminderTimer?.cancel();
    // _reminderTimer = Timer.periodic(Duration(seconds: 30), (timer) {
    //   print("inside _reminderTimer");
    //   if (_reminderTime != null) {
    //     final now = DateTime.now();
    //     final currentTime =
    //         "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";
    //     print("reminder current time $currentTime");
    //     print(_reminderTime);
    //     if (currentTime == _reminderTime) {
    //       _showReminderDialog();
    //     }
    //   }
    // });
  }

  Future<void> _clearReminder() async {
    SharedPreferenceManager.saveReminderTime("");
    SharedPreferenceManager.saveReminderMessage("");

    _reminderTime = null;
    _reminderMessage = null;
  }

  void _showReminderDialog() {
    print("inside _showReminderDialog");
    // if (globalNavigatorKey.currentContext == null) return;

    double screenWidth = screenWidthRecognizer(globalNavigatorKey.currentContext ?? Get.context!);

    showDialog(
        context: globalNavigatorKey.currentContext ?? Get.context!,
        builder: (BuildContext context) {
          return Dialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Container(
              width: screenWidth - 40,
              padding: const EdgeInsets.only(bottom: 5),
              // width: double.infinity,
              decoration: BoxDecoration(
                color: Color(
                    0xFF15181F), //value.defaultTheme ? Colors.white : Color(0xFF15181F),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.white54,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: screenWidth * 0.7,
                        margin: const EdgeInsets.symmetric(
                          vertical: 20,
                          horizontal: 10,
                        ),
                        child: Text(
                          "Reminder",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8, right: 8, bottom: 8.0),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [

                      Text(
                        _reminderMessage ?? "-",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          // fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(
                        height: 10,
                      )

                    ]),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 12.0, right: 12, bottom: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 5,
                        ),
                        ElevatedButton(
                          onPressed: () async {
                            Navigator.pop(context);
                          },
                          child: Text(
                            'OK',
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                          ),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        }
    );
  }
}