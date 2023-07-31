import 'package:dozen_diamond/Provider/api_data_provider.dart';
import 'package:dozen_diamond/components/helper.dart';
import 'package:dozen_diamond/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';

import 'package:dozen_diamond/models/review_stock_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/constants.dart';
import '../core/custom_colors_light.dart';
import '../models/api_models/get_review_purchase_request.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/edit_recommended_dialog1.dart';
import '../widgets/help_dialog_box.dart';

class ReviewPurchasePage extends StatefulWidget {
  const ReviewPurchasePage({Key? key}) : super(key: key);

  @override
  State<ReviewPurchasePage> createState() => _ReviewPurchasePageState();
}

class _ReviewPurchasePageState extends State<ReviewPurchasePage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero).then((value) async {
      await getReviewPuchase();
    });
  }

  Future<void> getReviewPuchase() async {
    try {
      progressbar(context);
      print("conetxtfrafa:");
      final pref = await SharedPreferences.getInstance();
      final response =
          await ApiDataProvider().getReviewPurchase(GetReviewPurchaseRequest(
        regId: pref.getInt("reg_id") ?? 0,
      ));
      if (response != null && response.data != null) {
        for (var i = 0; i < response.data!.length; i++) {
          reviewStockList.add(
            ReviewStocksModel(
              symSecurityId: response.data?[i].symSecurityId ?? "",
              stockName: response.data?[i].symSecurityId ?? "",
              highlightTargetPrice: false,
              intialPurchasePriceEditingController: TextEditingController(),
              targetPriceEditingController: TextEditingController(),
              currentPrice:
                  response.data?[i].stockCurrentPrice.toString() ?? "",
              noOfStocks: "",
              allocatedAmount:
                  response.data?[i].allocatedAmount?.toDouble() ?? 0,
              investmentAmount: "",
              remainingAmount: response.remainingAmount.toString(),
              stockUpperLimit: 0.0,
            ),
          );
        }
        if (mounted) {
          setState(() {
            Navigator.of(context).pop();
          });
        }
      }
    } catch (e) {}
  }

  final List<ReviewStocksModel> reviewStockList = [];

  void onAllStockPressedfun() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const BottomNavigationbar(),
      ),
    );
  }

  Widget header(String title, String button) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: MediaQuery.of(context).size.width * 0.6,
          margin:
              const EdgeInsets.only(left: 10, top: 20, right: 0, bottom: 10),
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
            ),
          ),
        ),
        InkWell(
          onTap: () {},
          child: Container(
            margin:
                const EdgeInsets.only(left: 0, top: 10, right: 20, bottom: 0),
            padding: const EdgeInsets.all(3.0),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(
                Radius.circular(
                  10,
                ),
              ),
              border: Border.all(
                color: const Color(0xFF0099CC),
                width: 2,
              ),
              gradient: const LinearGradient(
                  colors: [
                    Color(0xFF0099CC),
                    Colors.transparent,
                  ],
                  begin: FractionalOffset(0.0, 0.0),
                  end: FractionalOffset(1.0, 0.0),
                  stops: [0.0, 1.0],
                  tileMode: TileMode.clamp),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(5, 0, 0, 3.5),
                  child: const Icon(
                    Icons.refresh_outlined,
                    color: Colors.white,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.fromLTRB(5, 0, 10, 5),
                  child: Text(
                    button,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                )
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget titleOfTables(String stockName, String currPrice, String allocatedCash,
      String marketOrder, String initialPurrPrice, String targetPrice) {
    const titleFontSize = 13.5;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      // physics: NeverScrollableScrollPhysics(),
      primary: false,
      child: IntrinsicHeight(
        child: Row(
          children: [
            SizedBox(
              height: cellheight,
              width: cellWidth,
              child: Text(
                stockName,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: titleFontSize,
                ),
              ),
            ),
            SizedBox(
              width: cellWidth,
              height: cellheight,
              child: Text(
                currPrice,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: titleFontSize,
                ),
              ),
            ),
            SizedBox(
              width: cellWidth,
              height: cellheight,
              child: Text(
                allocatedCash,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: titleFontSize,
                ),
              ),
            ),
            SizedBox(
              width: cellWidth,
              height: cellheight,
              child: Text(
                marketOrder,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: titleFontSize,
                ),
              ),
            ),
            SizedBox(
              width: cellWidth,
              height: cellheight,
              child: Text(
                initialPurrPrice,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: titleFontSize,
                ),
              ),
            ),
            SizedBox(
              width: cellWidth,
              height: cellheight,
              child: const Text(
                "Target Price",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: titleFontSize,
                ),
              ),
            ),
            SizedBox(
              width: cellWidth,
              height: cellheight,
              child: IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => const HelpDialogBoxUpperLimit(),
                  );
                },
                icon: const Icon(
                  Icons.help_outline_sharp,
                  color: Colors.blue,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget checkBox(bool values, void Function(bool?)? onChanges) {
    return Align(
      alignment: Alignment.topCenter,
      child: SizedBox(
        width: 20,
        height: 20,
        child: Theme(
          data: ThemeData(unselectedWidgetColor: Colors.white),
          child: Checkbox(
            value: values,
            onChanged: onChanges,
          ),
        ),
      ),
    );
  }

  Widget validatorAlertDialog(String msg,
      {bool enableProceed = false, int index = 0}) {
    return AlertDialog(
      backgroundColor: Colors.transparent,
      content: Container(
        padding: const EdgeInsets.only(
          top: 20,
          bottom: 10,
          left: 20,
          right: 20,
        ),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(
            20,
          ),
          border: Border.all(
            color: Colors.white,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              msg,
              style: const TextStyle(
                color: Colors.white,
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  debugPrint("horse");
                  if (enableProceed) {
                    setState(() {
                      reviewStockList[index].highlightTargetPrice = true;
                    });
                  }
                },
                child: const Text(
                  "Ok",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget textfeilds(int index, bool targethighlight,
      TextEditingController? controller, Color color) {
    return Container(
      margin: const EdgeInsets.only(left: 5),
      width: double.infinity,
      height: 25,
      child: TextFormField(
        // controller: reviewStockList[index].targetPriceEditingController,
        controller: controller,
        style: const TextStyle(
          color: Colors.white,
        ),
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          errorStyle: const TextStyle(
            color: Colors.white,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              width: 0.7,
              color: color,
              // color: targethighlight ? Colors.red : Colors.white,
            ),
          ),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(
              width: 1,
              color: Colors.white,
            ),
          ),
          hintStyle: const TextStyle(color: Colors.white),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 0,
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }

  final cellWidth = 100.0;
  final cellheight = 30.0;

  Widget tableContent() {
    return ListView.separated(
        padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        primary: false,
        shrinkWrap: true,
        separatorBuilder: (context, index) => const Divider(
              thickness: 1,
              color: Colors.white54,
              indent: 15,
              endIndent: 15,
            ),
        itemCount: reviewStockList.length,
        itemBuilder: (context, index) {
          reviewStockList[index].intialPurchasePriceEditingController.text =
              reviewStockList[index].currentPrice;
          return SizedBox(
            width: cellWidth * 7,
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Name',
                          maxLines: 1,
                          // textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      Text(
                        '${reviewStockList[index].stockName}',
                        maxLines: 1,
                        // textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Current price',
                          // textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      Text(
                        '${reviewStockList[index].currentPrice.toString()}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Allocated amount',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      Text(
                        '${reviewStockList[index].allocatedAmount.toString()}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Market order',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      checkBox(reviewStockList[index].isMarketOrder, (p0) {
                        setState(() {
                          reviewStockList[index].isMarketOrder =
                              !reviewStockList[index].isMarketOrder;
                        });
                      }),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Initial purchase price',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: cellheight,
                        width: cellWidth,
                        child: reviewStockList[index].isMarketOrder
                            ? const SizedBox(
                                width: double.infinity,
                              )
                            : Container(
                                // margin: const EdgeInsets.only(right: 5),
                                width: double.infinity,
                                height: 25,
                                child: TextFormField(
                                  controller: reviewStockList[index]
                                      .intialPurchasePriceEditingController,
                                  style: const TextStyle(
                                    color: Colors.white,
                                  ),
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(
                                    errorStyle: TextStyle(
                                      color: Colors.white,
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        width: 0.7,
                                        color: Colors.white,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        width: 1,
                                        color: Colors.white,
                                      ),
                                    ),
                                    hintStyle: TextStyle(color: Colors.white),
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 0,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Target price',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: cellheight,
                        width: cellWidth,
                        child: textfeilds(
                          index,
                          reviewStockList[index].highlightTargetPrice,
                          reviewStockList[index].targetPriceEditingController,
                          reviewStockList[index].highlightTargetPrice
                              ? Colors.deepOrangeAccent
                              : Colors.white,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  SizedBox(
                    height: cellheight,
                    width: cellWidth,
                    child: InkWell(
                      onTap: () {
                        final enteredTp = reviewStockList[index]
                            .targetPriceEditingController
                            .text;
                        final enteredIpp = reviewStockList[index]
                            .intialPurchasePriceEditingController
                            .text;
                        final iPP = double.tryParse(enteredIpp) ?? 0.0;
                        final cP = double.tryParse(
                                reviewStockList[index].currentPrice) ??
                            0.0;

                        final isMO = reviewStockList[index].isMarketOrder;

                        final tP = double.tryParse(enteredTp) ?? 0.0;
                        // if (_targetPriceHighLightCell)
                        if (reviewStockList[index].highlightTargetPrice) {
                          showDialog(
                              barrierDismissible: false,
                              context: context,
                              builder: (context) {
                                print(
                                    "protocall07 : ${reviewStockList[index].intialPurchasePriceEditingController}");
                                return EditRecommendedDialog(
                                  symSecurityId:
                                      reviewStockList[index].symSecurityId,
                                  stockName: reviewStockList[index].stockName,
                                  tE: reviewStockList[index]
                                      .targetPriceEditingController
                                      .text,
                                  initialPurchasePrice: reviewStockList[index]
                                      .intialPurchasePriceEditingController
                                      .text,
                                  currentStockPrice:
                                      reviewStockList[index].currentPrice,
                                  allocatedCash:
                                      reviewStockList[index].allocatedAmount,
                                );
                              });
                          return;
                        }
                        showDialog(
                            context: context,
                            builder: (context) {
                              if (isMO) {
                                if (enteredTp.isEmpty) {
                                  return validatorAlertDialog(
                                      "Please enter Target Price for creating the ladder");
                                } else if (tP < iPP) {
                                  return validatorAlertDialog(
                                      "Please enter Target Price grerater than Current Price (${reviewStockList[index].currentPrice})");
                                } else if (tP < 2 * cP) {
                                  return validatorAlertDialog(
                                      "Target price should be at least twice greater than Current Price (${2 * cP})",
                                      enableProceed: true,
                                      index: index);
                                } else {
                                  return EditRecommendedDialog(
                                    symSecurityId:
                                        reviewStockList[index].symSecurityId,
                                    stockName: reviewStockList[index].stockName,
                                    tE: reviewStockList[index]
                                        .targetPriceEditingController
                                        .text,
                                    initialPurchasePrice: reviewStockList[index]
                                        .intialPurchasePriceEditingController
                                        .text,
                                    currentStockPrice:
                                        reviewStockList[index].currentPrice,
                                    allocatedCash:
                                        reviewStockList[index].allocatedAmount,
                                  );
                                }
                              } else {
                                if (enteredTp.isEmpty || enteredIpp.isEmpty) {
                                  return validatorAlertDialog(
                                      "Please enter Initial Purchase Price & Target price for creating the ladder");
                                } else if (cP < iPP) {
                                  return validatorAlertDialog(
                                      "Please enter Initial Purchase Price between 0 and ${reviewStockList[index].currentPrice}");
                                } else if (tP < iPP) {
                                  return validatorAlertDialog(
                                      "Please enter Target Price grerater than Initial Purchase Price (${reviewStockList[index].intialPurchasePriceEditingController.text})");
                                } else if (tP < 2 * iPP) {
                                  return validatorAlertDialog(
                                      "We Recommend you to please keep Target price atleast twice greater than Initial Purchase Price (${2 * iPP})",
                                      enableProceed: true,
                                      index: index);
                                } else {
                                  FocusManager.instance.primaryFocus?.unfocus();
                                  return EditRecommendedDialog(
                                    symSecurityId:
                                        reviewStockList[index].symSecurityId,
                                    stockName: reviewStockList[index].stockName,
                                    tE: reviewStockList[index]
                                        .targetPriceEditingController
                                        .text,
                                    initialPurchasePrice: reviewStockList[index]
                                        .intialPurchasePriceEditingController
                                        .text,
                                    currentStockPrice:
                                        reviewStockList[index].currentPrice,
                                    allocatedCash:
                                        reviewStockList[index].allocatedAmount,
                                  );
                                }
                              }
                            });
                      },
                      child: Container(
                        alignment: Alignment.centerRight,
                        width: double.infinity,
                        height: double.infinity,
                        child: Image.asset(
                          "lib/assets/icons/ladder4.png",
                          height: 27,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                ],
              ),
            ),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Stack(
          children: [
            // Padding(
            //   padding: const EdgeInsets.only(top: 60.0),
            //   child:
            Container(
              margin: const EdgeInsets.only(top: 60),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  header("Review Purchase Page", "Reset"),
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      primary: false,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          // const SizedBox(
                          //   height: 20,
                          // ),
                          // titleOfTables(
                          //   "Name",
                          //   "Current Price",
                          //   "Allocated Cash",
                          //   "Market Order ?",
                          //   "Initial Purchase Price",
                          //   "Target Price",
                          // ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 4.0),
                            child: Divider(
                              thickness: 1,
                              color: Colors.white24,
                            ),
                          ),
                          // const SizedBox(
                          //   height: 10,
                          // ),
                          SizedBox(
                              // height:
                              //     MediaQuery.of(context).size.height - 320,
                              // width: cellWidth * 7,
                              child: tableContent()),
                        ],
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      ElevatedButton(
                        // style: OutlinedButton.styleFrom(
                        //   shape: RoundedRectangleBorder(
                        //     borderRadius: BorderRadius.circular(5),
                        //   ),
                        //   side: const BorderSide(
                        //     color: Color(0xFF0099CC),
                        //   ),
                        // ),
                        onPressed: (() {
                          {
                            Navigator.of(context).pop();
                          }
                        }),
                        child: const Text(
                          "Review Allocation",
                          style: kBodyTextbig,
                        ),
                      ),
                      // OutlinedButton(
                      //   onPressed: () => showDialog<String>(
                      //     context: context,
                      //     builder: (BuildContext context) =>
                      //         const WarningInvestDialog(),
                      //   ),
                      //   style: OutlinedButton.styleFrom(
                      //     padding: const EdgeInsets.symmetric(
                      //       // vertical: 15,
                      //       horizontal: 30,
                      //     ),
                      //     side: const BorderSide(
                      //       color: Color(0xFF0099CC),
                      //     ),
                      //   ),
                      //   child: Text('Place Order',
                      //       style: kBodyTextbig.copyWith(
                      //           color: Color(0xFF0099CC))),
                      // ),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                ],
              ),
            ),
            // ),
            const CustomAppBar()
          ],
        ),
      ),
    );
  }
}
