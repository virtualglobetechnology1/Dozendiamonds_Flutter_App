import 'package:flutter/material.dart';

class HelpDialogBoxUpperLimit extends StatefulWidget {
  const HelpDialogBoxUpperLimit({
    Key? key,
  }) : super(key: key);

  @override
  State<HelpDialogBoxUpperLimit> createState() =>
      _HelpDialogBoxUpperLimitState();
}

class _HelpDialogBoxUpperLimitState extends State<HelpDialogBoxUpperLimit> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(7),
        side: const BorderSide(
          color: Colors.white38,
          width: 1,
        ),
      ),
      actionsAlignment: MainAxisAlignment.center,
      backgroundColor: const Color(0xFF15181F),
      // actions: [
      //   Row(
      //     children: [
      //       Expanded(
      //         child: Container(
      //           margin: const EdgeInsets.all(5),
      //           child: OutlinedButton(
      //             style: OutlinedButton.styleFrom(
      //               shape: RoundedRectangleBorder(
      //                 borderRadius: BorderRadius.circular(5),
      //               ),
      //               side: const BorderSide(
      //                 color: Color(0xFF0099CC),
      //               ),
      //             ),
      //             onPressed: () {
      //               Navigator.pop(context);
      //             },
      //             child: const Text(
      //               'Cancel',
      //               style: TextStyle(color: Color(0xFF0099CC)),
      //             ),
      //           ),
      //         ),
      //       ),
      //       Expanded(
      //         child: Container(
      //           margin: const EdgeInsets.all(5),
      //           child: ElevatedButton(
      //             style: OutlinedButton.styleFrom(
      //               shape: RoundedRectangleBorder(
      //                 borderRadius: BorderRadius.circular(5),
      //               ),
      //               side: const BorderSide(
      //                 color: Colors.white,
      //               ),
      //             ),
      //             onPressed: () {
      //               Navigator.pushReplacement(
      //                 context,
      //                 MaterialPageRoute(
      //                   builder: (context) => const BottomNavigationbar(
      //                     switchIndex: 3,
      //                   ),
      //                 ),
      //               );
      //             },
      //             child: const Text(
      //               'Invest',
      //               style: TextStyle(
      //                 color: Colors.white,
      //                 fontSize: 16,
      //               ),
      //             ),
      //           ),
      //         ),
      //       ),
      //     ],
      //   )
      // ],
      title: const Text(
        "Help",
        style: TextStyle(
          color: Colors.white,
        ),
      ),
      content: Wrap(
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: 5.0),
            child: Text(
              "Target Price:",
              style: TextStyle(
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(
            width: 5,
          ),
          Text(
            "Maximum price you expect to sell all your holdings",
            style: TextStyle(
              color: Colors.amber,
            ),
          ),
        ],
      ),
    );
  }
}
