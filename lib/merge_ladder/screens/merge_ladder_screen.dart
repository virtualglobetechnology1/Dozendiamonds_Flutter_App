

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_flutter/global/constants/currency_constants.dart';

import '../../DD_Navigation/stateManagement/navigation_provider.dart';
import '../model/ladder_list_model.dart';
import '../stateManagement/dart/merge_ladder_provider.dart';

class MergeLadderScreen extends StatelessWidget {
  MergeLadderScreen({super.key});

  late NavigationProvider navigationProvider;
  late CurrencyConstants currencyConstantsProvider;
  late MergeLadderProvider mergeLadderProvider;

  @override
  Widget build(BuildContext context) {

    navigationProvider = Provider.of<NavigationProvider>(context, listen: true);
    currencyConstantsProvider = Provider.of<CurrencyConstants>(context, listen: true);
    mergeLadderProvider = Provider.of<MergeLadderProvider>(context, listen: true);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, var result) {
        navigationProvider.selectedIndex = navigationProvider.previousSelectedIndex;

      },
      child: SafeArea(
        child: Scaffold(
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(left: 8.0, right: 8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: 10,
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Merge Ladders',
                        style: TextStyle(
                            fontSize: 20
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 15,
                  ),

                  Text(
                    'Target : ${currencyConstantsProvider.currency}${mergeLadderProvider.target}',
                  ),

                  const SizedBox(
                    height: 5,
                  ),

                  Text(
                    'Cash Already Allocated : ${currencyConstantsProvider.currency}${mergeLadderProvider.cashAlreadyAllocated}',
                  ),

                  const SizedBox(
                    height: 5,
                  ),

                  Text(
                    'Step Size : ${currencyConstantsProvider.currency}${mergeLadderProvider.stepSize}',
                  ),

                  const SizedBox(
                    height: 5,
                  ),

                  Text(
                    'Order Size : ${mergeLadderProvider.orderSize}',
                  ),

                  const SizedBox(
                    height: 5,
                  ),

                  Text(
                    'Current Price : ${currencyConstantsProvider.currency}${mergeLadderProvider.currentPrice}',
                  ),

                  const SizedBox(
                    height: 5,
                  ),

                  Text(
                    'Current Stock Owned : ${mergeLadderProvider.currentStockOwn}',
                  ),

                  const SizedBox(
                    height: 5,
                  ),

                  Text(
                    'Cash Needed : ${currencyConstantsProvider.currency}${mergeLadderProvider.cashNeeded}',
                  ),

                  const SizedBox(
                    height: 25,
                  ),

                  buildLadderTable(context),

                  SizedBox(
                    height: 30,
                  ),

                  (mergeLadderProvider.selectedLadder != "")
                      ?buildAcceptChangeButton(context)
                      :Container(),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildAcceptChangeButton(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(

          style: OutlinedButton.styleFrom(
            backgroundColor: const Color(0xFF0099CC),
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
            side: const BorderSide(
              color: Color(0xFF0099CC),
            ),
          ),
          onPressed: () {

          },
          child: const Text(
              'Merge Ladders',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white)
          ),
        ),
      ],
    );
  }

  Widget buildLadderTable(BuildContext context) {
    return Column(
      children: [
        buildLadderTableHeading(context, "Target", "Initial Buy Price", "Number of Stocks", "Cash Needed", "Active or Inactive", "Select"),

        Container(
          height: MediaQuery.of(context).size.height * 0.2,
          child: ListView.builder(
              itemCount: mergeLadderProvider.stockLadders.length,
              itemBuilder: (BuildContext context, int index) {
                return Column(
                  children: [
                    for (var i = 0; i < mergeLadderProvider.stockLadders[index].ladders.length; i++)
                      buildLadderTableBodyTitleElement(
                        mergeLadderProvider.stockLadders[index].ladders[i],
                          context,
                      ),
                  ],
                );
              }),
        ),
      ],
    );
  }

  Widget buildLadderTableHeading(
      BuildContext context,
      String heading1,
      String heading2,
      String heading3,
      String heading4,
      String heading5,
      String heading6,
      {bool currentPriceCell = false, Key? key, bool formatToComma = false}) {
    return  IntrinsicHeight(
      key: key,
      child: Row(children: [

        Flexible(
          child: Container(
            height: double.infinity,
            width: double.infinity,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(color: Colors.white, width: 0.5),
            ),
            child: Text(
              heading1,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.greenAccent, fontSize: 15),
            ),
          ),
        ),
        Flexible(
          child: Container(
            height: double.infinity,
            width: double.infinity,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(color: Colors.white, width: 0.5),
            ),
            child: Text(
              heading2,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.greenAccent, fontSize: 15),
            ),
          ),
        ),
        Flexible(
          child: Container(
            height: double.infinity,
            width: double.infinity,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(color: Colors.white, width: 0.5),
            ),
            child: Text(
              heading3,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.greenAccent, fontSize: 15),
            ),
          ),
        ),

        Flexible(
          child: Container(
            height: double.infinity,
            width: double.infinity,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(color: Colors.white, width: 0.5),
            ),
            child: Text(
              heading4,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.greenAccent, fontSize: 15),
            ),
          ),
        ),

        Flexible(
          child: Container(
            height: double.infinity,
            width: double.infinity,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(color: Colors.white, width: 0.5),
            ),
            child: Text(
              heading5,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.greenAccent, fontSize: 15),
            ),
          ),
        ),

        Flexible(
          child: Container(
            height: double.infinity,
            width: double.infinity,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(color: Colors.white, width: 0.5),
            ),
            child: Text(
              heading6,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.greenAccent, fontSize: 15),
            ),
          ),
        ),

      ]),
    );
  }

  Widget buildLadderTableBodyTitleElement(
      Ladder ladderData,
      BuildContext context,
      {bool currentPriceCell = false, Key? key, bool formatToComma = false}) {
    return  IntrinsicHeight(
      key: key,
      child: Row(children: [

        Flexible(
          child: Container(
            height: double.infinity,
            width: double.infinity,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(color: Colors.white, width: 0.5),
            ),
            child: Text(
              ladderData.ladTargetPrice,
              textAlign: TextAlign.center,

            ),
          ),
        ),
        Flexible(
          child: Container(
            height: double.infinity,
            width: double.infinity,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(color: Colors.white, width: 0.5),
            ),
            child: Text(
              ladderData.ladInitialBuyPrice,
              textAlign: TextAlign.center,

            ),
          ),
        ),
        Flexible(
          child: Container(
            height: double.infinity,
            width: double.infinity,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(color: Colors.white, width: 0.5),
            ),
            child: Text(
              ladderData.ladCurrentQuantity.toString(),
              textAlign: TextAlign.center,
            ),
          ),
        ),

        Flexible(
          child: Container(
            height: double.infinity,
            width: double.infinity,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(color: Colors.white, width: 0.5),
            ),
            child: Text(
              ladderData.ladCashNeeded,
              textAlign: TextAlign.center,
            ),
          ),
        ),

        Flexible(
          child: Container(
            height: double.infinity,
            width: double.infinity,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(color: Colors.white, width: 0.5),
            ),
            child: Text(
              ladderData.ladStatus.name,
              textAlign: TextAlign.center,
            ),
          ),
        ),

        Flexible(
          child: Container(
            height: double.infinity,
            width: double.infinity,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(color: Colors.white, width: 0.5),
            ),
            child: SizedBox(
              width: 30,
              height: 30,
              child: Checkbox(

                tristate: true, // Example with tristate
                value: mergeLadderProvider.selectedLadder == ladderData.ladId.toString(),
                activeColor: Colors.blue,
                onChanged: (bool? newValue) {
                  mergeLadderProvider.selectedLadder = ladderData.ladId.toString();
                },
              ),
            ),
          ),
        ),

      ]),
    );
  }
}
