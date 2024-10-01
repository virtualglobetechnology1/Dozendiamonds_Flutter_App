import 'package:dozen_diamond/create_ladder_easy/widgets/my_text_field.dart';
import 'package:dozen_diamond/global/constants/currency_constants.dart';
import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:dozen_diamond/ladder_add_or_withdraw_cash/ladder_add_or_withdraw_cash/stateManagement/ladder_add_or_withdraw_cash_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LadderAddOrWithdrawCashScreen extends StatelessWidget {
  LadderAddOrWithdrawCashScreen({super.key});

  late LadderAddOrWithdrawCashProvider ladderAddOrWithdrawCashProvider;
  late CurrencyConstants currencyConstantsProvider;

  @override
  Widget build(BuildContext context) {
    ladderAddOrWithdrawCashProvider =
        Provider.of<LadderAddOrWithdrawCashProvider>(context, listen: true);
    currencyConstantsProvider =
        Provider.of<CurrencyConstants>(context, listen: true);
    double screenWidth = screenWidthRecognizer(context);
    print("hello there");
    return SafeArea(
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
                    const Text(
                      'Add Cash to Ladder',
                      style: TextStyle(fontSize: 20),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 15,
                ),
                Text(
                  'Target : ${currencyConstantsProvider.currency}${ladderAddOrWithdrawCashProvider.target}',
                ),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  'Cash Already Allocated : ${currencyConstantsProvider.currency}${ladderAddOrWithdrawCashProvider.cashAlreadyAllocated}',
                ),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  'Step Size : ${currencyConstantsProvider.currency}${ladderAddOrWithdrawCashProvider.stepSize}',
                ),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  'Order Size : ${ladderAddOrWithdrawCashProvider.orderSize}',
                ),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  'Current Price : ${currencyConstantsProvider.currency}${ladderAddOrWithdrawCashProvider.currentPrice}',
                ),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  'Current Stock Owned : ${ladderAddOrWithdrawCashProvider.currentStockOwn}',
                ),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  'Cash Needed : ${currencyConstantsProvider.currency}${ladderAddOrWithdrawCashProvider.cashNeeded}',
                ),
                const SizedBox(
                  height: 15,
                ),
                buildLadderAddOrWithdrawCashFiled(context),
                SizedBox(
                  height: 30,
                ),
                buildAcceptChangeButton(context),
                buildBottomLabelSection(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  buildLadderAddOrWithdrawCashFiled(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          flex: 1,
          child: Center(
            child: Text(
              "Add Cash",
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyTextField(
                controller: ladderAddOrWithdrawCashProvider
                    .addOrWithdrawCashTextController,
                borderRadius: 5,
                currencyFormat: true,
                isFilled: true,
                elevation: 0,
                isLabelEnabled: false,
                borderWidth: 1,
                fillColor: Colors.transparent,
                contentPadding: const EdgeInsets.fromLTRB(20, 5, 20, 5),
                // textInputFormatters: [
                //   CurrencyInputFormatter(), // Apply the custom currency formatter
                // ],
                onChanged: (value) {},
                borderColor: Colors.white,
                labelText: "Enter Price",
                hintText: "Enter Price",
                maxLength: 9,
                counterText: "",
                // isLabelEnabled: false,
                overrideHintText: true,
                hintTextStyle: const TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500),
                focusedBorderColor: Colors.white,
                isPasswordField: false,

                isEnabled: true,
                // showLeadingWidget: true,
                textStyle: const TextStyle(fontSize: 16, color: Colors.white),
                keyboardType: TextInputType.number,

                validator: (value) {
                  print("inside of validator");
                  if (value!.isNotEmpty && value != "") {}
                  return null;
                },
              ),
              (ladderAddOrWithdrawCashProvider.adderAddOrWithdrawCashError ==
                      "")
                  ? Container()
                  : Text(
                      ladderAddOrWithdrawCashProvider
                          .adderAddOrWithdrawCashError,
                      style: const TextStyle(color: Colors.red),
                    )
            ],
          ),
        ),
      ],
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
          onPressed: () {},
          child: const Text('Accept Changes',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }

  Widget buildBottomLabelSection(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            const Expanded(
              flex: 1,
              child: Text(
                "New Stock to Buy",
              ),
            ),
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "0.0",
                ),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            const Expanded(
              flex: 1,
              child: Text(
                "New Cash Needed",
              ),
            ),
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "0.0",
                ),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            const Expanded(
              flex: 1,
              child: Text(
                // "Total Cost Allocated",
                "New Extra Cash generated per trade",
              ),
            ),
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "0.0",
                ),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          children: [
            const Expanded(
              flex: 1,
              child: Text(
                "New Order Size",
              ),
            ),
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "-",
                ),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 25,
        ),
      ],
    );
  }
}
