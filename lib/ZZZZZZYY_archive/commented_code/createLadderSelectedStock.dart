// Text('      Copy ladder parameters'),
                            // Checkbox(
                            //   shape: CircleBorder(),
                            //   side: MaterialStateBorderSide.resolveWith(
                            //     (states) => BorderSide(
                            //         width: 2.0,
                            //         color: themeValue.defaultTheme
                            //             ? Colors.black54
                            //             : Colors.grey),
                            //   ),
                            //   value: stockLadderProvData
                            //           .stockLadders?[i].copyCheckbox ??
                            //       false,
                            //   onChanged: (bool? value) {
                            //     print(
                            //         "these is the value in the onChanged Parameter $value");
                            //     // Update the state variable when the checkbox is changed
                            //     for (int j = 0;
                            //         j <
                            //             stockLadderProvData
                            //                 .stockLadders!.length;
                            //         j++) {
                            //       if (i == j) {
                            //         valueIndex = stockListIndex;

                            //         stockLadderProvData
                            //             .stockLadders?[i].copyCheckbox = value;

                            //         if (stockLadderProvData
                            //                 .stockLadders?[i].copyCheckbox ??
                            //             false) {
                            //           _copyLadderParameter(CopyLadderRequest(
                            //               clpId: stockLadderProvData.clpId,
                            //               ladId: stockLadderProvData
                            //                   .stockLadders?[i].ladId));
                            //         } else {
                            //           _copyLadderParameter(CopyLadderRequest(
                            //               clpId: stockLadderProvData.clpId,
                            //               ladId: null));
                            //         }
                            //         _getUserStockAndLadder();
                            //       } else {
                            //         stockLadderProvData
                            //             .stockLadders?[j].copyCheckbox = false;
                            //       }
                            //     }
                            //     setState(() {});
                            //   },
                            // ),
// ----------------------new function----------------
//these function navigates to the SearchPage, it is used and called when there are no  data available.
//   void navigateToSearchPage(BuildContext context) {
//     Navigator.of(context).push(MaterialPageRoute(
//       builder: (context) {
//         return SearchPage(
//           updateIndex: () {},
//           refreshProviderState: true,
//         );
//       },
//     ));
//   }