// import 'package:dozen_diamond/widgets/line_chart_widget.dart';
// import 'package:flutter/material.dart';

// import 'dropdown_item.dart';

// class AlertDialog1 extends StatefulWidget {
//   const AlertDialog1({
//     Key? key,
//   }) : super(key: key);

//   @override
//   State<AlertDialog1> createState() => _AlertDialog1State();
// }
 
// class _AlertDialog1State extends State<AlertDialog1> {
//   @override
//   Widget build(BuildContext context) {
//     bool isVisible = false;

//     return AlertDialog(
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(7),
//         side: const BorderSide(
//           color: Colors.white,
//           width: 1,
//         ),
//       ),
//       actionsAlignment: MainAxisAlignment.center,
//       backgroundColor: const Color(0xFF15181F),
//       actions: [
//         Row(
//           children: [
//             Expanded(
//               child: Container(
//                 margin: const EdgeInsets.all(5),
//                 child: ElevatedButton(
//                   style: OutlinedButton.styleFrom(
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(5),
//                     ),
//                     side: const BorderSide(
//                       color: Color(0xFF0099CC),
//                     ),
//                   ),
//                   onPressed: () {},
//                   child: const Text('Apply'),
//                 ),
//               ),
//             ),
//             Expanded(
//               child: Container(
//                 margin: const EdgeInsets.all(5),
//                 child: OutlinedButton(
//                   style: OutlinedButton.styleFrom(
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(5),
//                     ),
//                     side: const BorderSide(
//                       color: Color(0xFF0099CC),
//                     ),
//                   ),
//                   onPressed: () {},
//                   child: const Text(
//                     'Cancel',
//                     style: TextStyle(color: Color(0xFF0099CC)),
//                   ),
//                 ),
//               ),
//             )
//           ],
//         )
//       ],
//       title: const Text(
//         "Apply Stratergy",
//         style: TextStyle(
//           color: Colors.white,
//         ),
//       ),
//       content: StatefulBuilder(
//         builder:
//             (BuildContext context, void Function(void Function()) setState) {
//           return Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const Text(
//                 "Select one of the strtergy from below list to apply",
//                 style: TextStyle(
//                   color: Colors.white,
//                 ),
//               ),
//               const SizedBox(
//                 height: 10,
//               ),
//               const DropdownItem(),
//               if (!isVisible)
//                 Center(
//                   child: Visibility(
//                     child: Container(
//                       margin: const EdgeInsets.fromLTRB(0, 20, 10, 0),
//                       height: 200,
//                       width: 300,
//                       child: const LineChartSample(
//                         isShowingMainData: true,
//                       ),
//                     ),
//                   ),
//                 )
//             ],
//           );
//         },
//       ),
//     );
//   }
// }
