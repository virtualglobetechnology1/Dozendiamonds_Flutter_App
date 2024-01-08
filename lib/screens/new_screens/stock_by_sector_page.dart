import 'package:dozen_diamond/Provider/api_data_provider.dart';
import 'package:dozen_diamond/Provider/socketProvider.dart';
import 'package:dozen_diamond/models/api_models/add_user_stocks_draft_request.dart';
import 'package:dozen_diamond/models/api_models/delete_user_stocks_draft_request.dart';
import 'package:dozen_diamond/models/api_models/get_stock_name_list_request.dart';
import 'package:dozen_diamond/models/sector_stock_selected_model.dart';
import 'package:dozen_diamond/screens/selected_stocks.dart';
import 'package:dozen_diamond/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/api_models/get_user_stock_draft_request.dart';
import '../../models/api_models/get_user_stock_draft_response.dart';
import '../../widgets/nav_drawer.dart';
import '../../widgets/selected_stock_warning_dialog.dart';

class StockBySectorPage extends StatefulWidget {
  final String selectedSector;
  final bool refreshProviderState;

  final Function updateIndex;
  const StockBySectorPage(
      {Key? key,
      required this.selectedSector,
      required this.updateIndex,
      required this.refreshProviderState})
      : super(key: key);

  @override
  State<StockBySectorPage> createState() => _SelectedStockPageState();
}

class _SelectedStockPageState extends State<StockBySectorPage> {
  // DataProvider? _dataProvider;
  SocketProvider _socketProvider({bool listen = true}) {
    return Provider.of<SocketProvider>(context, listen: listen);
  }

  bool isLoading = true;
  int currentPage = 1;
  int currentPage1 = 0;
  List<int> stockIdList = [];
  List<GetUserStockDraftResponse> _selectedStockList = [];

  @override
  void initState() {
    super.initState();
    getSelectedStockList();
  }

  @override
  void dispose() {
    // _socketProvider(listen: false).unsubscribeStock();
    super.dispose();
  }

  // void removeFromList(int index) {
  //   bankingSectorStockSelectedList.removeAt(index);
  //   notifyListeners();
  // }
  void _updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _removeSelectedStock(int symId) async {
    final pref = await SharedPreferences.getInstance();
    await ApiDataProvider()
        .deleteUserStocksDraftList(DeleteUserStocksDraftRequest(
      regId: pref.getInt("reg_id").toString(),
      stockList: [symId],
    ))
        .then((value) {
      if (!value!.error!) {
        getSelectedStockList();
      } else {
        showDialog(
            context: context,
            builder: (context) {
              return SelectedStockWarningDialog(
                warningMessage: value.message!,
              );
            });
      }
    });
  }

  Future<bool> _deleteStockDraftList(int index) async {
    bool deleteStock = false;

    final pref = await SharedPreferences.getInstance();
    await ApiDataProvider()
        .deleteUserStocksDraftList(DeleteUserStocksDraftRequest(
      regId: pref.getInt("reg_id").toString(),
      stockList: [
        _socketProvider(listen: false)
            .bankingSectorStockSelectedList[index]
            .symId
      ],
    ))
        .then((value) {
      if (!value!.error!) {
        getSelectedStockList();
        _socketProvider(listen: false).updateSelectedStock(index, false);
        deleteStock = true;
      } else {
        showDialog(
            context: context,
            builder: (context) {
              return SelectedStockWarningDialog(
                warningMessage: value.message!,
              );
            });
      }
    });
    return deleteStock;
  }

  Future<void> getSelectedStockList() async {
    isLoading = true;
    SharedPreferences.getInstance().then((pref) {
      ApiDataProvider()
          .getUserStocksDraftList(GetUserStockDraftRequest(
        regId: pref.getInt("reg_id").toString(),
      ))
          .then((value) {
        _selectedStockList = value!;
        _bseStockNameList(currentPage);
      });
    });
    // _updateState();
  }

  void _bseStockNameList(int pageNumber) async {
    if (mounted) {
      setState(() {
        isLoading = true;
      });
    }
    ApiDataProvider()
        .getStockNameList(GetStockNameListRequest(
      sector: widget.selectedSector,
      pageNumber: pageNumber,
    ))
        .then((res) {
      print("truck${res?.length}");
      try {
        final List<SectorStockSelectedModel> stockListTemp = [];
        for (var i = 0; i < res!.length; i++) {
          bool _isSelected = false;
          if (_selectedStockList.isNotEmpty) {
            for (int j = 0; j < _selectedStockList.length; j++) {
              if (_selectedStockList[j].symId == res[i].symId) {
                _isSelected = true;
              }
            }
          }
          stockListTemp.add(
            SectorStockSelectedModel(
                symExchange: res[i].symExchange!,
                symGroup: res[i].symGroup!,
                symSecurityId: res[i].symSecurityId!,
                symId: res[i].symId!,
                currentValue: "",
                changeInValue: "",
                percentVariation: "",
                symSymbol: res[i].symSymbol!,
                stockName: res[i].symIssuerName!,
                subStockDetail: res[i].symSecurityName!,
                isSelected: _isSelected),
          );
        }
        _socketProvider(listen: false).updateSectorList(stockListTemp);
        _socketProvider(listen: false).initSocket();
        Future.delayed(const Duration(milliseconds: 300)).then((value) {
          _socketProvider(listen: false).emitStock();
          // _updateState();
          if (mounted) {
            setState(() {
              isLoading = false;
            });
          }
        });
      } catch (e) {
        print(e.toString());
      }
    });
  }

  Future<void> updateSelectedStockList(int index) async {
    // for (var i = 0;
    //     i <
    //         _socketProvider(listen: false)
    //             .bankingSectorStockSelectedList
    //             .length;
    //     i++) {
    //   if (_socketProvider(listen: false)
    //       .bankingSectorStockSelectedList[i]
    //       .isSelected) {
    //     stockIdList.add(_socketProvider(listen: false)
    //         .bankingSectorStockSelectedList[i]
    //         .symId);
    //   }
    // }
    // progressbar(context);
    final pref = await SharedPreferences.getInstance();
    await ApiDataProvider()
        .addUserStocksDraftList(AddUserStocksDraftRequest(
      regId: pref.getInt("reg_id").toString(),
      stockList: [
        _socketProvider(listen: false)
            .bankingSectorStockSelectedList[index]
            .symId
      ],
    ))
        .then((response) {
      if (response!.message == "only 12 stocks must be added") {
        showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                content: Text(
                    "Only 12 stocks can be added, To add new stock remove stock from selected stock"),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7),
                  side: const BorderSide(
                    color: Colors.white,
                    width: 1,
                  ),
                ),
                actionsAlignment: MainAxisAlignment.center,
                backgroundColor: const Color(0xFF15181F),
              );
            });
      } else {
        _socketProvider(listen: false).updateSelectedStock(index, true);
      }
    });
  }

  Future<void> getStockList(int pageNunmber) async {
    setState(() {
      isLoading = true;
    });
    getSelectedStockList();
    final res =
        await ApiDataProvider().getStockNameList(GetStockNameListRequest(
      sector: "",
      pageNumber: pageNunmber,
    ));
    print("truck${res?.length}");
    try {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
      final List<SectorStockSelectedModel> stockListTemp = [];
      for (var i = 0; i < res!.length; i++) {
        bool _isSelected = false;
        if (_selectedStockList.isNotEmpty) {
          for (int j = 0; j < _selectedStockList.length; j++) {
            if (_selectedStockList[j].symId == res[i].symId) {
              _isSelected = true;
            }
          }
        }
        stockListTemp.add(
          SectorStockSelectedModel(
            symExchange: res[i].symExchange!,
            symGroup: res[i].symGroup!,
            symSecurityId: res[i].symSecurityId!,
            symId: res[i].symId!,
            currentValue: "",
            changeInValue: "",
            percentVariation: "",
            symSymbol: res[i].symSymbol!,
            stockName: res[i].symIssuerName!,
            subStockDetail: res[i].symSecurityName!,
            isSelected: _isSelected,
          ),
        );
      }
      _socketProvider(listen: false).updateSectorList(stockListTemp);
      _socketProvider(listen: false).initSocket();
      Future.delayed(const Duration(milliseconds: 300)).then((value) {
        _socketProvider(listen: false).emitStock();
      });
    } catch (e) {
      print(e.toString());
    }
  }

  List<Widget> _selectedStockTag() {
    return _selectedStockList.map((selectedStock) {
      return Container(
        margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        padding: EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(7),
          color: Colors.black,
          border: Border.all(
            color: Colors.white,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(selectedStock.symSecurityId!),
            SizedBox(
              width: 10,
            ),
            IconButton(
                constraints: BoxConstraints(
                    maxHeight: 35, minHeight: 35, minWidth: 30, maxWidth: 30),
                padding: EdgeInsets.zero,
                onPressed: () async {
                  bool _stockInListExist = false;
                  int? indexIfExist;

                  List<SectorStockSelectedModel> stockList =
                      _socketProvider(listen: false)
                          .bankingSectorStockSelectedList;

                  for (int i = 0; i < stockList.length; i++) {
                    if (stockList[i].symId == selectedStock.symId) {
                      _stockInListExist = true;
                      indexIfExist = i;
                    }
                  }
                  if (_stockInListExist) {
                    await _deleteStockDraftList(indexIfExist!);
                  } else {
                    _removeSelectedStock(selectedStock.symId!);
                  }
                },
                icon: Icon(
                  Icons.remove_circle_outline,
                  color: Colors.red,
                ))
          ],
        ),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        print("jetray1: ");
        if (widget.refreshProviderState == true) {
          print("jetray");
          await getStockList(currentPage1);
        }
        Navigator.of(context).pop();
        return true;
      },
      child: Scaffold(
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        resizeToAvoidBottomInset: false,
        drawer: const NavigationDrawerWidget(),
        body: SafeArea(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 60.0),
                child: Column(
                  children: [
                    Expanded(
                      child: Column(children: [
                        Align(
                          alignment: Alignment.topLeft,
                          child: Container(
                            margin: const EdgeInsets.fromLTRB(20, 20, 0, 10),
                            child: Text(
                              'Select Stocks (${widget.selectedSector})',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        _socketProvider(listen: false)
                                .bankingSectorStockSelectedList
                                .isEmpty
                            ? Container(
                                margin: EdgeInsets.only(
                                    top: MediaQuery.of(context).size.height *
                                        0.25),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Center(
                                      child: Text("No Stocks Available"),
                                    ),
                                  ],
                                ),
                              )
                            : Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20),
                                  child: isLoading
                                      ? const Center(
                                          child: CircularProgressIndicator(
                                            color: Colors.white,
                                          ),
                                        )
                                      : ListView.separated(
                                          itemBuilder: (context, index) {
                                            final pV = double.tryParse(
                                                _socketProvider()
                                                    .bankingSectorStockSelectedList[
                                                        index]
                                                    .percentVariation);
                                            return Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Expanded(
                                                  flex: 3,
                                                  child: Row(
                                                    children: [
                                                      Container(
                                                        padding:
                                                            const EdgeInsets
                                                                    .symmetric(
                                                                horizontal: 10,
                                                                vertical: 5),
                                                        decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        20),
                                                            color: index % 2 ==
                                                                    0
                                                                ? Colors.green
                                                                : Colors.green),
                                                        child: Text(
                                                          _socketProvider()
                                                              .bankingSectorStockSelectedList[
                                                                  index]
                                                              .symExchange,
                                                          style:
                                                              const TextStyle(),
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                        width: 20,
                                                      ),
                                                      Expanded(
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text(
                                                              _socketProvider()
                                                                  .bankingSectorStockSelectedList[
                                                                      index]
                                                                  .symSecurityId,
                                                              style:
                                                                  const TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontSize: 18,
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                              height: 5,
                                                            ),
                                                            Text(_socketProvider()
                                                                .bankingSectorStockSelectedList[
                                                                    index]
                                                                .stockName),
                                                            // Text(
                                                            //   " (${_socketProvider().bankingSectorStockSelectedList[index].percentVariation}%)",
                                                            //   style:
                                                            //       TextStyle(
                                                            //     fontSize: 14,
                                                            //     color: pV !=
                                                            //             null
                                                            //         ? pV < 0
                                                            //             ? Colors
                                                            //                 .red
                                                            //             : pV == 0
                                                            //                 ? Colors.white
                                                            //                 : Colors.green
                                                            //         : Colors.transparent,
                                                            //   ),
                                                            // ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Flexible(
                                                  child: Theme(
                                                    data: ThemeData(
                                                        unselectedWidgetColor:
                                                            Colors.white),
                                                    child: _socketProvider()
                                                            .bankingSectorStockSelectedList[
                                                                index]
                                                            .isSelected
                                                        ? IconButton(
                                                            onPressed:
                                                                () async {
                                                              if (await _deleteStockDraftList(
                                                                  index)) {
                                                                _socketProvider(
                                                                        listen:
                                                                            false)
                                                                    .updateSelectedStock(
                                                                        index,
                                                                        false);
                                                                getSelectedStockList();
                                                              }
                                                            },
                                                            icon: Icon(
                                                              Icons
                                                                  .remove_circle_outline,
                                                              color: Colors.red,
                                                            ),
                                                          )
                                                        : IconButton(
                                                            onPressed:
                                                                () async {
                                                              await updateSelectedStockList(
                                                                  index);
                                                              getSelectedStockList();
                                                            },
                                                            icon: Icon(
                                                              Icons.add,
                                                              color:
                                                                  Colors.green,
                                                            ),
                                                          ),
                                                  ),
                                                ),
                                              ],
                                            );
                                          },
                                          itemCount: _socketProvider()
                                              .bankingSectorStockSelectedList
                                              .length,
                                          separatorBuilder: (context, index) =>
                                              const Divider(
                                            color: Colors.white24,
                                          ),
                                        ),
                                ),
                              )
                      ]),
                    ),
                    if (!isLoading)
                      Container(
                        decoration: BoxDecoration(
                            border:
                                Border(top: BorderSide(color: Colors.white))),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                if (currentPage > 1)
                                  Container(
                                    margin: const EdgeInsets.only(
                                        left: 40, bottom: 0),
                                    child: InkWell(
                                      child: const Icon(
                                        Icons
                                            .keyboard_double_arrow_left_outlined,
                                        textDirection: TextDirection.rtl,
                                        color: Colors.blue,
                                        size: 40,
                                      ),
                                      onTap: () async {
                                        if (currentPage > 1) {
                                          currentPage -= 1;

                                          getSelectedStockList();
                                          // _bseStockNameList(currentPage);
                                        }
                                      },
                                    ),
                                  )
                                else
                                  const SizedBox(),
                                if (_socketProvider(listen: false)
                                        .bankingSectorStockSelectedList
                                        .length >=
                                    10)
                                  Container(
                                    margin: const EdgeInsets.only(
                                        right: 40, bottom: 0),
                                    child: InkWell(
                                      child: const Icon(
                                        Icons
                                            .keyboard_double_arrow_right_outlined,
                                        color: Colors.blue,
                                        size: 40,
                                      ),
                                      onTap: () async {
                                        currentPage += 1;

                                        getSelectedStockList();
                                        // _bseStockNameList(currentPage);
                                      },
                                    ),
                                  )
                                else
                                  const SizedBox()
                              ],
                            ),
                            if (_selectedStockList.isNotEmpty) ...[
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    margin: EdgeInsets.only(left: 20, top: 1),
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      'Selected stocks',
                                      style: TextStyle(
                                          color: Colors.cyan, fontSize: 17),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Container(
                                constraints: BoxConstraints(maxHeight: 90),
                                width: MediaQuery.of(context).size.width * 0.9,
                                child: SingleChildScrollView(
                                  padding: EdgeInsets.zero,
                                  scrollDirection: Axis.vertical,
                                  child: Wrap(children: _selectedStockTag()),
                                ),
                              ),
                              Container(
                                margin: EdgeInsets.only(
                                    right: 10, top: 5, bottom: 10),
                                alignment: Alignment.centerRight,
                                child: ElevatedButton(
                                    onPressed: () async {
                                      await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: ((context) =>
                                                  SelectedStocksPage(
                                                      updateIndex: () {}))));
                                      // Navigator.of(context).pop(paneer);
                                      Navigator.pop(context);
                                    },
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.cyan,
                                        padding: EdgeInsets.zero),
                                    child: Text('Next',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 17))),
                              ),
                            ],

                            // Row(
                            //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            //   children: [
                            //     Expanded(
                            //       child: Container(
                            //         margin: const EdgeInsets.symmetric(
                            //             horizontal: 130, vertical: 5),
                            //         child: ElevatedButton(
                            //           onPressed: () async {
                            //             await updateSelectedStockList();
                            //           },
                            //           style: ElevatedButton.styleFrom(
                            //               padding: EdgeInsets.symmetric(
                            //                   horizontal: 40.0, vertical: 20.0),
                            //               backgroundColor: Colors.blue,
                            //               shape: RoundedRectangleBorder(
                            //                   borderRadius: BorderRadius.circular(30.0))),
                            //           child: const Text(
                            //             'Continue',
                            //             style: TextStyle(
                            //               color: Colors.white,
                            //               fontSize: 17,
                            //             ),
                            //           ),
                            //         ),
                            //       ),
                            //     )
                            //   ],
                            // ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const CustomAppBar(
                refreshProviderState: true,
              )
            ],
          ),
        ),
        // floatingActionButton: check.isNotEmpty
        //     ? FloatingActionButton.extended(
        //         backgroundColor: const Color(0xff2596be),
        //         elevation: 20,
        //         onPressed: () async {
        //           await updateSelectedStockList();
        //           // Navigator.of(context).pop("saquib");
        //           // Navigator.of(context).pop("sheikh");
        //           Navigator.of(context).pop();
        //           widget.updateIndex(1);
        //         },
        //         label: const Text("Continue"),
        //       )
        //     : const SizedBox(),
      ),
    );
  }
}
