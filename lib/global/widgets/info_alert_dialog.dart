import 'package:flutter/material.dart';
import 'package:dozen_diamond/global/constants/theme_manager.dart';

class InfoAlertDialog {
  Widget infoAlertDialog(BuildContext context, String title, String message) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
          width: double.infinity,
          height: MediaQuery.sizeOf(context).height * 0.3,
          decoration: BoxDecoration(
            color: Color(0xFF15181F),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.close,
                        size: 25,
                      )),
                  SizedBox(
                    width: 10,
                  ),
                  Text(title, style: TextStyle(fontSize: 20)),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Text(message, style: TextStyle(fontSize: 16)),
              )
            ],
          )),
      backgroundColor: darkbackGroundColor,
    );
  }
}
