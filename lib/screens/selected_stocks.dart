import 'package:dozen_diamond/Provider/api_data_provider.dart';
import 'package:dozen_diamond/components/helper.dart';
import 'package:dozen_diamond/models/api_models/delete_user_stocks_draft_request.dart';
import 'package:dozen_diamond/screens/new_screens/search_page.dart';
import 'package:flutter/material.dart';

import 'package:dozen_diamond/widgets/nav_drawer.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Provider/selected_stock_socket_provider.dart';
import '../models/api_models/get_user_stock_draft_request.dart';
import '../models/sector_stock_selected_model.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/custom_home_app_bar.dart';
import '../login/widgets/login_button.dart';
import '../widgets/selected_stock_warning_dialog.dart';
import 'rebalance_page.dart';

class SelectedStocksPage extends StatefulWidget {
  final Function updateIndex;
  final bool pushReplacementSearch;
  SelectedStocksPage(
      {super.key,
      required this.updateIndex,
      this.pushReplacementSearch = false});

  @override
  State<SelectedStocksPage> createState() => _SelectedStocksPageState();
}

class _SelectedStocksPageState extends State<SelectedStocksPage> {
  // DataProvider? _dataProvider;
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  SelectedStockSocketProvider _selectedSocketSocketProvider(
      {bool listen = true}) {
    return Provider.of<SelectedStockSocketProvider>(context, listen: listen);
  }

  bool isLoading = true;

  final List<SectorStockSelectedModel> stockListTemp = [];
  @override
  void dispose() {
    _selectedSocketSocketProvider(listen: false).unsubscribeStock();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _getStockDraftList();
  }

  void onAllStockPressedfun() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            SearchPage(refreshProviderState: true, updateIndex: () {}),
      ),
    ).then((value) {
      _selectedSocketSocketProvider(listen: false).clearList();
      _getStockDraftList();
    });
  }

  void _triggerDrawer() {
    _key.currentState!.openDrawer();
  }

  void _getStockDraftList() async {
    SharedPreferences.getInstance().then((pref) {
      progressbar(context);
      ApiDataProvider()
          .getUserStocksDraftList(GetUserStockDraftRequest(
        regId: pref.getInt("reg_id").toString(),
      ))
          .then((res) {
        Navigator.of(context).pop();
        try {
          if (mounted) {
            setState(() {
              isLoading = false;
            });
          }
          for (var i = 0; i < res!.length; i++) {
            stockListTemp.add(
              SectorStockSelectedModel(
                symExchange: res[i].symExchange!,
                symGroup: res[i].symGroup!,
                symSecurityId: res[i].symSecurityId!,
                symId: int.tryParse(res[i].symId.toString()) ?? 0,
                currentValue: res[i].stockCurrentPrice ?? "",
                changeInValue: "",
                percentVariation: "",
                symSymbol: res[i].symSymbol!,
                stockName: res[i].symIssuerName!,
                subStockDetail: res[i].symSecurityName!,
              ),
            );
          }

          _selectedSocketSocketProvider(listen: false)
              .updateSectorList(stockListTemp);

          Future.delayed(const Duration(milliseconds: 700)).then((value) {
            _selectedSocketSocketProvider(listen: false).initSocket();
            Future.delayed(const Duration(milliseconds: 300)).then((value) {
              _selectedSocketSocketProvider(listen: false).emitStock();
            });
          });
          Future.delayed(const Duration(milliseconds: 300)).then((value) {});
        } catch (e) {
          print(e.toString());
        }
      });
    });
  }

  void _deleteStockDraftList(int index) async {
    SharedPreferences.getInstance().then((pref) {
      ApiDataProvider()
          .deleteUserStocksDraftList(DeleteUserStocksDraftRequest(
        regId: pref.getInt("reg_id").toString(),
        stockList: [
          _selectedSocketSocketProvider(listen: false)
              .bankingSectorStockSelectedList[index]
              .symId
        ],
      ))
          .then((res) {
        try {
          if (!res!.status!) {
            if (mounted) {
              setState(() {
                isLoading = false;
              });
            }
            _selectedSocketSocketProvider(listen: false).clearList();
            _getStockDraftList();
          } else {
            showDialog(
                context: context,
                builder: (context) {
                  return SelectedStockWarningDialog(
                    warningMessage: res.message!,
                  );
                });
          }
        } catch (e) {
          print(e.toString());
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _key,
      resizeToAvoidBottomInset: false,
      drawer: const NavigationDrawerWidget(),
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 60.0),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: Container(
                      margin: const EdgeInsets.fromLTRB(20, 5, 0, 5),
                      child: Text(
                        _selectedSocketSocketProvider(listen: false)
                                .bankingSectorStockSelectedList
                                .isEmpty
                            ? "No Stocks Selected"
                            : 'Selected Stocks',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Expanded(
                    child: ListView.separated(
                      itemBuilder: (context, index) {
                        final pV = double.tryParse(
                            _selectedSocketSocketProvider()
                                .bankingSectorStockSelectedList[index]
                                .percentVariation);
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                flex: 3,
                                child: Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 5),
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          color: index % 2 == 0
                                              ? Colors.green
                                              : Colors.green),
                                      child: Text(
                                        _selectedSocketSocketProvider()
                                            .bankingSectorStockSelectedList[
                                                index]
                                            .symExchange,
                                        style: const TextStyle(),
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 20,
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            _selectedSocketSocketProvider()
                                                .bankingSectorStockSelectedList[
                                                    index]
                                                .symSecurityId,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 18,
                                            ),
                                          ),
                                          const SizedBox(
                                            height: 5,
                                          ),
                                          Text(_selectedSocketSocketProvider()
                                              .bankingSectorStockSelectedList[
                                                  index]
                                              .stockName),
                                          // Text(
                                          //   " (${_selectedSocketSocketProvider().bankingSectorStockSelectedList[index].percentVariation}%)",
                                          //   style: TextStyle(
                                          //     fontSize: 14,
                                          //     color: pV != null
                                          //         ? pV < 0
                                          //             ? Colors.red
                                          //             : pV == 0
                                          //                 ? Colors.white
                                          //                 : Colors.green
                                          //         : Colors.transparent,
                                          //   ),
                                          // ),
                                          const SizedBox(
                                            width: 20,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Flexible(
                                child: IconButton(
                                  onPressed: () {
                                    _deleteStockDraftList(index);
                                  },
                                  icon: const Icon(
                                    Icons.remove_circle_outline,
                                    color: Colors.white,
                                  ),
                                ),
                              )
                            ],
                          ),
                        );
                      },
                      itemCount: stockListTemp.length,
                      separatorBuilder: (context, index) => const Divider(
                        color: Colors.white24,
                        height: 10,
                      ),
                    ),
                  ),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 5, vertical: 5),
                            child: LoginButton(
                              switchIndex: 0,
                              buttonText: "Search More Stocks",
                              fun: onAllStockPressedfun,
                            ),
                          ),
                        ),
                        _selectedSocketSocketProvider()
                                .bankingSectorStockSelectedList
                                .isEmpty
                            ? const SizedBox()
                            : Expanded(
                                child: Container(
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 5, vertical: 5),
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          // PlanBuy()
                                          builder: (context) =>
                                              const RebalancePage(),
                                        ),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Color(0xFF0099CC),
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 15),
                                      side: const BorderSide(
                                        color: Color(0xFF0099CC),
                                      ),
                                    ),
                                    child: Text(
                                      'Rebalance Frequency',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            CustomHomePageAppBar(
              leadingAction: _triggerDrawer,
            ),
          ],
        ),
      ),
    );
  }
}
