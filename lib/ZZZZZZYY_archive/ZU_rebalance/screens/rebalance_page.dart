// import 'package:dozen_diamond/DD_Navigation/widgets/bottom_nav_bar.dart';
// import 'package:dozen_diamond/ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
// // import 'package:dozen_diamond/ZI_Search/models/sector_stock_selected_model.dart';
// import 'package:dozen_diamond/global/widgets/selected_stock_warning_dialog.dart';

// import '../../ZU_rebalance/models/add_rebalance_stock_request.dart';
// import '../../ZU_rebalance/models/get_rebalance_stock_draft_request.dart';
// import '../../ZR_allocation/screens/review_investment_page.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../../ZU_rebalance/widgets/helprebalancedialogbox.dart';

// import 'package:socket_io_client/socket_io_client.dart' as IO;
// import 'dart:convert';
// import '../services/rebalance_rest_api_service.dart';

// class RebalancePage extends StatefulWidget {
//   const RebalancePage({Key? key}) : super(key: key);

//   @override
//   State<RebalancePage> createState() => _RebalancePageState();
// }

// class _RebalancePageState extends State<RebalancePage> {
//   String dropdownvalue = 'Weekly';
//   List<String> list = <String>[
//     'Weekly',
//     'Monthly',
//     'Quarterly',
//     'Yearly',
//   ];
//   List<SectorStockSelectedModel> stockList = [];

//   IO.Socket socket = IO.io('http://192.168.1.41:3000', <String, dynamic>{
//     'transports': ['websocket'],
//     'autoConnect': true
//   });

//   Future<void> initSocket() async {
//     try {
//       socket.connect();
//       socket.onConnect((data) {
//         print('Connect: ${socket.id}');
//       });
//       for (var i = 0; i < stockList.length; i++) {
//         socket.on(stockList[i].symSymbol, (stockData3) {
//           print(("hitman$stockData3").toString());
//           try {
//             print(("hitman123${stockData3["v"]["chp"]}").toString());
//             stockList[i].percentVariation = "${stockData3["v"]["chp"]}";
//             stockList[i].currentValue = "${stockData3["v"]["lp"]}";
//             stockList[i].changeInValue = "${stockData3["v"]["ch"]}";
//             _updateUI();
//           } catch (e) {
//             print(e.toString());
//           }
//         });
//       }
//     } catch (e) {
//       print("don3${e.toString()}");
//     }
//   }

//   Future<void> emitStock() async {
//     try {
//       List<String> symbolArrayList = [];
//       for (var i = 0; i < stockList.length; i++) {
//         symbolArrayList.add(
//           stockList[i].symSymbol,
//         );
//       }
//       socket.emit("subscribeStocks", json.encode(symbolArrayList));
//     } catch (e) {
//       print("don1${e.toString()}");
//     }
//   }

//   Future<void> unsubscribeStock() async {
//     try {
//       for (var i = 0; i < stockList.length; i++) {
//         socket.emit("unsubscribeStocks",
//             "${stockList[i].symExchange}:${stockList[i].symSecurityId}-${stockList[i].symGroup}");
//       }
//     } catch (e) {
//       print(e.toString());
//     }
//   }

//   void _updateUI() {
//     if (mounted) {
//       setState(() {});
//     }
//   }

//   @override
//   void dispose() {
//     super.dispose();
//     unsubscribeStock();
//   }

//   @override
//   void initState() {
//     super.initState();
//     _getRebalanceStockDraft();
//   }

//   bool isLoading = true;

//   void _getRebalanceStockDraft() async {
//     SharedPreferences.getInstance().then((pref) {
//       RebalanceRestApiService()
//           .getRebalanceStocksDraftList(GetRebalanceStockDraftRequest(
//         regId: pref.getInt("reg_id").toString(),
//       ))
//           .then((res) {
//         try {
//           setState(() {
//             dropdownvalue =
//                 (res?.rebalanceFrequency!.substring(0, 1))!.toUpperCase() +
//                     (res?.rebalanceFrequency!.substring(1))!;
//             isLoading = false;
//           });
//           // print("jambo${res!.data!.length}");
//           for (var i = 0; i < res!.data!.length; i++) {
//             stockList.add(
//               SectorStockSelectedModel(
//                 rebalanceFrequency: res.rebalanceFrequency!,
//                 symExchange: res.data![i].symExchange!,
//                 symGroup: res.data![i].symGroup!,
//                 symSecurityId: res.data![i].symSecurityId!,
//                 symId: int.tryParse(res.data![i].symId.toString()) ?? 0,
//                 currentValue: res.data![i].stockCurrentPrice!,
//                 changeInValue: "",
//                 percentVariation: "",
//                 symSymbol: res.data![i].symSymbol!,
//                 stockName: res.data![i].symIssuerName!,
//                 subStockDetail: res.data![i].symSecurityName!,
//               ),
//             );
//           }
//           _updateUI();
//           initSocket();
//           Future.delayed(const Duration(milliseconds: 300)).then((value) {
//             emitStock();
//           });
//         } catch (e) {
//           print(e.toString());
//         }
//       });
//     });
//   }

//   void _addrebalanceStockDraft() async {
//     SharedPreferences.getInstance().then((pref) {
//       RebalanceRestApiService()
//           .addRebalanceStockList(AddRebalanceStockRequest(
//         rebalanceFrequency: dropdownvalue.toLowerCase(),
//         regId: pref.getInt("reg_id").toString(),
//       ))
//           .then((res) {
//         try {
//           print(res);
//           if (mounted) {
//             setState(() {
//               isLoading = false;
//             });
//           }
//           showDialog(
//               context: context,
//               builder: (context) {
//                 return SelectedStockWarningDialog(
//                   warningMessage:
//                       "Rebalance frequency for selected stocks is $dropdownvalue",
//                 );
//               });
//         } catch (e) {
//           print(e.toString());
//         }
//       });
//     });
//   }

//   void onAllStockPressedfun() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => const BottomNavigationbar(),
//       ),
//     );
//   }

//   Widget stockListingWidget(int index) {
//     final pV = double.tryParse(stockList[index].percentVariation);
//     return Column(
//       children: [
//         Container(
//           margin: const EdgeInsets.fromLTRB(20, 5, 20, 0),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Expanded(
//                 flex: 3,
//                 child: Row(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 10, vertical: 5),
//                       decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(20),
//                           color:
//                               // index % 2 == 0 ? Colors.green :
//                               Colors.transparent),
//                       child: Text(
//                         stockList[index].symExchange,
//                         style: const TextStyle(),
//                       ),
//                     ),
//                     const SizedBox(
//                       width: 10,
//                     ),
//                     Expanded(
//                       // flex: 3,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             stockList[index].symSecurityId,
//                             style: const TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: 18,
//                             ),
//                           ),
//                           const SizedBox(
//                             height: 5,
//                           ),
//                           Text(stockList[index].stockName),
//                           // Text(
//                           //   " (${stockList[index].percentVariation}%)",
//                           //   style: TextStyle(
//                           //     fontSize: 14,
//                           //     color: pV != null
//                           //         ? pV < 0
//                           //             ? Colors.red
//                           //             : pV == 0
//                           //                 ? Colors.white
//                           //                 : Colors.green
//                           //         : Colors.transparent,
//                           //   ),
//                           // ),
//                           const SizedBox(
//                             width: 20,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Expanded(
//                 child: Text(
//                   dropdownvalue,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.normal,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//               Expanded(
//                 child: Text(
//                   stockList[index].currentValue,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.normal,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//         const Divider(
//           color: Colors.white54,
//           indent: 20,
//           endIndent: 20,
//           // height: 10,
//         ),
//       ],
//     );
//   }

//   Widget detailes() {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.start,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           margin: const EdgeInsets.fromLTRB(20, 0, 0, 5),
//           child: const Text(
//             "Details",
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//         Expanded(
//           child: stockList.isEmpty
//               ? const Center(
//                   child: CircularProgressIndicator(),
//                 )
//               : ListView.builder(
//                   itemBuilder: (context, index) => stockListingWidget(index),
//                   itemCount: stockList.length,
//                 ),
//         ),
//       ],
//     );
//   }

//   Widget rebalanceFrequency() {
//     return Container(
//       margin: const EdgeInsets.symmetric(
//         horizontal: 0,
//         vertical: 5,
//       ),
//       padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 0),
//       decoration: BoxDecoration(
//         border: Border.all(
//           color: Colors.white,
//         ),
//         borderRadius: BorderRadius.circular(7),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const SizedBox(
//             width: 5,
//           ),
//           isLoading
//               ? Container(
//                   child: CircularProgressIndicator(),
//                   height: 25,
//                   width: 25,
//                   margin: EdgeInsets.all(10),
//                 )
//               : Center(
//                   child: Theme(
//                     data: Theme.of(context).copyWith(
//                       canvasColor: Colors.black,
//                     ),
//                     child: DropdownButtonHideUnderline(
//                       child: DropdownButton(
//                         alignment: Alignment.center,
//                         value: dropdownvalue,
//                         icon: const Icon(
//                           Icons.keyboard_arrow_down,
//                           color: Colors.white,
//                         ),
//                         menuMaxHeight: 150,
//                         autofocus: true,
//                         isDense: false,
//                         borderRadius: BorderRadius.circular(12),
//                         elevation: 5,
//                         items: list.map((String items) {
//                           return DropdownMenuItem(
//                             value: items,
//                             child: Text(
//                               items,
//                               style: const TextStyle(
//                                 color: Colors.white,
//                               ),
//                             ),
//                           );
//                         }).toList(),
//                         onChanged: (String? newValue) {
//                           dropdownvalue = newValue!;

//                           _addrebalanceStockDraft();
//                         },
//                       ),
//                     ),
//                   ),
//                 ),
//         ],
//       ),
//     );
//   }

//   Widget topSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       mainAxisAlignment: MainAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             InkWell(
//               onTap: () {
//                 showDialog(
//                   context: context,
//                   builder: (context) => const HelpRebalanceDialogBox(),
//                 );
//               },
//               child: Container(
//                 margin: const EdgeInsets.fromLTRB(20, 20, 0, 0),
//                 child: const Icon(
//                   Icons.help_outline,
//                   color: Colors.white,
//                 ),
//               ),
//             ),
//             Expanded(
//               flex: 1,
//               child: Container(
//                 margin: const EdgeInsets.fromLTRB(20, 0, 0, 0),
//                 child: const Text(
//                   "Rebalancing Frequency",
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 22,
//                   ),
//                 ),
//               ),
//             ),
//             Expanded(
//               flex: 1,
//               child: Container(
//                   margin: const EdgeInsets.fromLTRB(35, 10, 30, 0),
//                   child: rebalanceFrequency()),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   Widget bottomSection() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         // const Spacer(),
//         Flexible(
//           // flex: 2,
//           child: Container(
//             // margin: const EdgeInsets.only(right: 20),
//             child: ElevatedButton(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => const ReviewInvestmentPage(),
//                   ),
//                 );
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xFF0099CC),
//                 // shape:
//                 //   RoundedRectangleBorder(
//                 //     borderRadius: BorderRadius.circular(7.0),
//                 //     side: const BorderSide(
//                 //       width: 3,
//                 //       color: Colors.transparent,
//                 //     ),
//                 //   ),
//               ),
//               child: const Padding(
//                 padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
//                 child: Text(
//                   'Review Allocation',
//                   textAlign: TextAlign.center,
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget disclamer() {
//     return const Padding(
//       padding: EdgeInsets.only(
//         left: 20.0,
//         top: 0,
//         right: 20,
//         bottom: 20,
//       ),
//       child: Text(
//         "*Rebalancing frequencies is the most common and most disciplined rebalancing method.An investor chooses a rate of recurrence to rebalance,such as quarterly, semiannually or annually. ",
//         style: TextStyle(
//           fontWeight: FontWeight.normal,
//           fontSize: 12,
//           color: Colors.white54,
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       resizeToAvoidBottomInset: false,
//       body: SafeArea(
//         child: Stack(
//           children: [
//             Padding(
//               padding: const EdgeInsets.only(top: 60.0),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   topSection(),
//                   Expanded(
//                     child: Column(
//                       mainAxisSize: MainAxisSize.max,
//                       children: [
//                         const SizedBox(
//                           height: 5,
//                         ),
//                         Expanded(child: detailes()),
//                         Column(
//                           children: [
//                             bottomSection(),
//                             const SizedBox(
//                               height: 20,
//                             ),
//                             const Divider(
//                               color: Colors.white54,
//                               indent: 20,
//                               endIndent: 20,
//                             ),
//                           ],
//                         )
//                       ],
//                     ),
//                   )
//                 ],
//               ),
//             ),
//             CustomHomeAppBarWithProvider(backButton: true),
//           ],
//         ),
//       ),
//     );
//   }
// }
