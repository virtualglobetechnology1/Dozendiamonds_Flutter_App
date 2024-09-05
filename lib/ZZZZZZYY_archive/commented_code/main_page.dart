  // Widget sellBuyContainer(String info, String text) {
  //   return Row(
  //     children: [
  //       Container(
  //         margin: const EdgeInsets.only(right: 5),
  //         padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
  //         decoration: BoxDecoration(
  //           color: (info == "SELL")
  //               ? const Color.fromARGB(255, 228, 40, 27)
  //               : const Color.fromARGB(255, 1, 182, 7),
  //           borderRadius: const BorderRadius.all(
  //             Radius.circular(5),
  //           ),
  //         ),
  //         child: Text(
  //           info,
  //           style: const TextStyle(
  //             color: Colors.white,
  //           ),
  //         ),
  //       ),
  //       Text(
  //         text,
  //         style: const TextStyle(
  //           color: Colors.white,
  //         ),
  //       ),
  //     ],
  //   );
  // }
  // Future<void> tradingStatusDialog(
  //     String? msg, String? buttonMsg, bool? forDeactivating) async {
  //   return showDialog(
  //     barrierDismissible: false,
  //     context: context,
  //     builder: (context) {
  //       return AlertDialog(
  //         backgroundColor: Colors.transparent,
  //         content: Container(
  //           padding: const EdgeInsets.only(
  //             top: 20,
  //             bottom: 10,
  //             left: 20,
  //             right: 20,
  //           ),
  //           width: double.infinity,
  //           decoration: BoxDecoration(
  //             color: Colors.black,
  //             borderRadius: BorderRadius.circular(
  //               20,
  //             ),
  //             border: Border.all(
  //               color: Colors.white,
  //             ),
  //           ),
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             children: [
  //               Text(
  //                 msg!,
  //                 style: const TextStyle(
  //                   color: Colors.white,
  //                 ),
  //               ),
  //               const SizedBox(
  //                 height: 20,
  //               ),
  //               Row(
  //                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //                 children: [
  //                   Expanded(
  //                     flex: 2,
  //                     child: TextButton(
  //                       onPressed: () {
  //                         Navigator.of(context).pop();
  //                         activateAllLadderDialog(context, forDeactivating);
  //                       },
  //                       child: Text(
  //                         buttonMsg!,
  //                         style:
  //                             TextStyle(color: Color(0xFF0099CC), fontSize: 16),
  //                       ),
  //                     ),
  //                   ),
  //                   Expanded(
  //                     child: TextButton(
  //                       onPressed: () {
  //                         Navigator.of(context).pop();
  //                       },
  //                       child: const Text(
  //                         "Go Back",
  //                         style: TextStyle(color: Colors.white, fontSize: 16),
  //                       ),
  //                     ),
  //                   ),
  //                 ],
  //               )
  //             ],
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }
