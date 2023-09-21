import 'package:dozen_diamond/Provider/api_data_provider.dart';
import 'package:dozen_diamond/models/api_models/get_stocks_allocated_amount_request.dart';
import 'package:dozen_diamond/models/api_models/get_user_remaining_amount_request.dart';
import 'package:dozen_diamond/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/custom_colors_light.dart';
import '../models/stocklister_model.dart';
import 'review_purchase_page.dart';

class ReviewInvestmentPage extends StatefulWidget {
  const ReviewInvestmentPage({super.key});

  @override
  State<ReviewInvestmentPage> createState() => _ReviewInvestmentPageState();
}

class _ReviewInvestmentPageState extends State<ReviewInvestmentPage> {
  final List<StockLister> _stockLister = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _getStocksAllocatedAmountList();
    _getUserRemainingAmount();
  }

  void _getUserRemainingAmount() async {
    SharedPreferences.getInstance().then((pref) {
      ApiDataProvider()
          .getUserRemainingAmount(GetUserRemainingAmountRequest(
        regId: pref.getInt("reg_id").toString(),
      ))
          .then((res) {
        try {
          if (mounted) {
            setState(() {
              isLoading = false;
              int remainingAmount;
              remainingAmount = res!.data!;
              print("trackRecord:$remainingAmount");
            });
          }
        } catch (e) {
          print(e.toString());
        }
      });
    });
  }

  void _getStocksAllocatedAmountList() async {
    SharedPreferences.getInstance().then((pref) {
      ApiDataProvider()
          .getStocksAllocatedAmountList(GetStocksAllocatedAmountRequest(
        regId: pref.getInt("reg_id").toString(),
      ))
          .then((res) {
        try {
          print("bcag456commet:$res");
          if (mounted) {
            print("bcag");
            setState(() {
              print("bcag123");
              isLoading = false;
              print("bcag456");

              for (var i = 0; i < res!.data!.length; i++) {
                _stockLister.add(
                  StockLister(
                    stockSecurityId: res.data![i].symSecurityId!,
                    stockName: res.data![i].symIssuerName!,
                    stockCompanyName: res.data![i].symExchange!,
                    allocatedPrice: res.data![i].allocatedAmount!.toString(),
                    remainingAmount: res.remainingAmount.toString(),
                  ),
                );
              }
            });
          }
        } catch (e) {
          print(e.toString());
        }
      });
    });
  }

  Widget remainingCash() {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              FaIcon(
                FontAwesomeIcons.handHoldingDollar,
                color: Colors.white,
              ),
              SizedBox(
                width: 15,
              ),
              Text(
                'Remaining Cash: ',
                style: TextStyle(
                  fontSize: 16,
                ),
              )
            ],
          ),
          Container(
            margin: const EdgeInsets.all(5),
            child: Text(
              _stockLister[0].remainingAmount,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget stockLister(
    String listedName,
    String companyName,
    String allocatedAmount,
    String remainingAmount,
    String stockSecurityId,
  ) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          padding: const EdgeInsets.only(bottom: 10),
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: Color.fromARGB(
                  255,
                  104,
                  101,
                  101,
                ),
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.transparent,
                ),
                child: Text(
                  companyName,
                  style: const TextStyle(),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                // flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      stockSecurityId,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Text(listedName),
                    const SizedBox(
                      width: 20,
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.30,
                    child: TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        enabledBorder: const OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 0.7,
                            color: Colors.white,
                          ),
                        ),
                        focusedBorder: const OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 1,
                            color: Colors.white,
                          ),
                        ),
                        hintText: allocatedAmount,
                        hintStyle: const TextStyle(color: Colors.white),
                        contentPadding: EdgeInsets.zero,
                        border: InputBorder.none,
                        prefixIcon: const Padding(
                          padding: EdgeInsets.only(bottom: 2.0),
                          child: Icon(
                            Icons.currency_rupee_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                      style: kBodyText,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            isLoading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 60.0),
                      child: Column(
                        children: [
                          Container(
                            alignment: Alignment.centerLeft,
                            margin: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            child: Text(
                              'Stocks (${_stockLister.length}/12)',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 17,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.symmetric(vertical: 5),
                            color: const Color.fromARGB(255, 45, 44, 44),
                            width: double.infinity,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  child: const Text(
                                    'Review Allocation',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 17.5,
                                      fontWeight: FontWeight.w100,
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 10),
                                  child: const Icon(
                                    Icons.more_vert,
                                    color: Color.fromARGB(255, 118, 115, 115),
                                    size: 28,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // for (var j = 0; j < _stockLister.length; j++)
                          //   stockLister(
                          //       _stockLister[j].stockName,
                          //       _stockLister[j].stockCompanyName,
                          //       _stockLister[j].allocatedPrice),
                          ..._stockLister
                              .map((e) => stockLister(
                                    e.stockName,
                                    e.stockCompanyName,
                                    e.allocatedPrice,
                                    e.remainingAmount,
                                    e.stockSecurityId,
                                  ))
                              .toList(),
                          // stockLister('HDFCBANK', 'HDFC Bank Ltd', '123'),
                          // stockLister('AXISBANK', 'Axis Bank Ltd', '123'),
                          // stockLister('INDUSINDBANK', 'Indusland Bank Ltd', '123'),
                          const SizedBox(
                            height: 30,
                          ),
                          remainingCash(),
                          const SizedBox(
                            height: 5,
                          ),
                          // Center(child: rebalanceFrequency()),
                          // const SizedBox(
                          //   height: 30,
                          // ),
                          Container(
                            width: 200,
                            margin: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            child: OutlinedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const ReviewPurchasePage(),
                                  ),
                                );
                              },
                              style: OutlinedButton.styleFrom(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 15),
                                side: const BorderSide(
                                  color: Color(0xFF0099CC),
                                ),
                              ),
                              child: const Text(
                                'Review Purchases',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFF0099CC),
                                  fontSize: 17,
                                ),
                              ),
                            ),
                          ),
                          // ElevatedButton(
                          //     onPressed: () {
                          //       // _getUserRemainingAmount();
                          //     },
                          //     child: Text(""))
                        ],
                      ),
                    ),
                  ),
            const CustomAppBar()
          ],
        ),
      ),
    );
  }
}
