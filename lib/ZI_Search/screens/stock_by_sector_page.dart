import 'package:dozen_diamond/Reusableconstantservices/notknown/helper.dart';
import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZB_accountInfoBar/stateManagement/custom_home_app_bar_provider.dart';
import 'package:dozen_diamond/ZI_Search/models/get_bse_stock_name_by_sector_request.dart';
import 'package:dozen_diamond/ZI_Search/screens/search_page.dart';
import 'package:dozen_diamond/createLadder/screens/createladderSelectStock.dart';
import 'package:dozen_diamond/login/constants/loginStyleConstants.dart';

import '../../ZB_accountInfoBar/widgets/custom_home_app_bar.dart';
import '../models/get_stock_name_list_request.dart';
import '../../ZI_search/models/sector_stock_selected_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/get_searching_stocks_by_name_request.dart';
import '../models/get_user_stock_draft_request.dart';
import '../models/get_user_stock_draft_response.dart';
import '../../DD_navigation/widgets/nav_drawer.dart';
import '../../global/widgets/selected_stock_warning_dialog.dart';
import '../models/add_user_stocks_draft_request.dart';
import '../models/delete_user_stocks_draft_request.dart';
import '../services/search_rest_api_service.dart';
import '../stateManagement/socketProvider.dart';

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
  CustomHomeAppBarProvider? appBarProvider;
  SocketProvider? _socketProviderWithoutListener;
  SocketProvider _socketProvider({bool listen = true}) {
    return Provider.of<SocketProvider>(context, listen: false);
  }

  final textEditingController = TextEditingController();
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
  //   stockList.removeAt(index);
  //   notifyListeners();
  // }
  void _updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> searchingStocKByName(int pageNumber, {String query = ""}) async {
    try {
      setState(() {
        // isLoading = true;
      });
      final res = await SearchRestApiService().getBseStockNameBySector(
          GetBseStockNameBySectorRequest(
              pageNumber: pageNumber,
              stockName: query,
              sector: widget.selectedSector));
      print("Here is your search response ${res?.data?[0].symId}");
      if (res?.status == true) {
        final List<SectorStockSelectedModel> searchByName = [];
        for (var i = 0; i < res!.data!.length; i++) {
          bool _isSelected = false;
          if (_selectedStockList.isNotEmpty) {
            for (int j = 0; j < _selectedStockList.length; j++) {
              if (_selectedStockList[j].symId == res.data![i].symId) {
                _isSelected = true;
              }
            }
          }
          searchByName.add(SectorStockSelectedModel(
            changeInValue: "",
            currentValue: "",
            percentVariation: "",
            stockName: res.data![i].symIssuerName!,
            subStockDetail: res.data![i].symSecurityName!,
            symSymbol: res.data![i].symSecurityId!,
            isInProfit: false,
            isSelected: _isSelected,
            symId: int.tryParse(res.data![i].symId.toString()) ?? 0,
            symExchange: res.data![i].symExchange ?? "",
            symGroup: res.data![i].symGroup ?? "",
            symIssuerName: res.data![i].symIssuerName ?? "",
            symSecurityId: res.data![i].symSecurityId ?? "",
          ));
        }
        _socketProvider(listen: false).updateSectorList(searchByName);
        if (mounted) {
          setState(() {
            isLoading = false;
          });
        }
        // _socketProviderWithoutListener?.initSocket();
        // Future.delayed(const Duration(microseconds: 300)).then(
        //   (value) {
        //     _socketProviderWithoutListener?.emitStock();
        //   },
        // );
      }
    } catch (e) {
      showCustomAlertDialogFromHelper(context, e.toString());
    }
  }

  Future<void> _removeSelectedStock(int symId, String symSecurityId) async {
    final pref = await SharedPreferences.getInstance();
    await SearchRestApiService()
        .deleteUserStocksDraftList(DeleteUserStocksDraftRequest(
      regId: pref.getInt("reg_id").toString(),
      stockList: [symId],
    ))
        .then((value) {
      if (value!.status!) {
        getSelectedStockList();
        appBarProvider!.fetchUserAccountDetails();
      } else {
        if (value.data?.anyLadderActive ?? false) {
          showDialog(
              context: context,
              builder: (context) {
                return SelectedStockWarningDialog(
                    warningMessage: value.message!,
                    ladderName: value.data?.ladders,
                    stockName: symSecurityId,
                    isForWarning: true,
                    symId: symId);
              });
        } else {
          showDialog(
              context: context,
              builder: (context) {
                return SelectedStockWarningDialog(
                  warningMessage: value.message!,
                  ladderName: value.data?.ladders,
                  stockName: symSecurityId,
                  isForWarning: false,
                  symId: symId,
                );
              });
        }
      }
    });
  }

  Future<void> _resetCreationStockList() async {
    await SearchRestApiService().resetCreationStockList().then((value) {
      if (value.status!) {
        print(value.msg);
        Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => CreateLadderSelectStock()));
      } else {
        print("Error: ${value.msg}");
      }
    });
  }

  Future<void> _deleteStockDraftList(
      int symId, String symSecurityId, int index) async {
    // List<int> stockIdList = [];

    // setState(() {
    //   isLoading = true;
    // });

    final pref = await SharedPreferences.getInstance();
    await SearchRestApiService()
        .deleteUserStocksDraftList(DeleteUserStocksDraftRequest(
      regId: pref.getInt("reg_id").toString(),
      stockList: [_socketProvider().stockList[index].symId] ?? [],
      forceDelete: false,
    ))
        .then((value) {
      if (value!.status!) {
        getSelectedStockList();
        appBarProvider!.fetchUserAccountDetails();
        _socketProviderWithoutListener!.updateSelectedStock(index, false);
      } else {
        print("here comes the data ${value.data!.anyLadderActive}");

        showDialog(
            context: context,
            builder: (context) {
              return SelectedStockWarningDialog(
                  warningMessage: value.message!,
                  ladderName: value.data?.ladders,
                  stockName: symSecurityId,
                  isForWarning: value.data?.anyLadderActive,
                  symId: symId);
            });
      }
    });
    // setState(() {
    //   isLoading = false;
    // });
  }
  // Future<void> _removeSelectedStock(int symId) async {
  //   final pref = await SharedPreferences.getInstance();
  //   await SearchRestApiService()
  //       .deleteUserStocksDraftList(DeleteUserStocksDraftRequest(
  //     regId: pref.getInt("reg_id").toString(),
  //     stockList: [symId],
  //   ))
  //       .then((value) {
  //     if (!value!.status!) {
  //       getSelectedStockList();
  //     } else {
  //       showDialog(
  //           context: context,
  //           builder: (context) {
  //             return SelectedStockWarningDialog(
  //               warningMessage: value.message!,
  //             );
  //           });
  //     }
  //   });
  // }

  // Future<bool> _deleteStockDraftList(int index) async {
  //   bool deleteStock = false;

  //   final pref = await SharedPreferences.getInstance();
  //   await SearchRestApiService()
  //       .deleteUserStocksDraftList(DeleteUserStocksDraftRequest(
  //     regId: pref.getInt("reg_id").toString(),
  //     stockList: [_socketProvider(listen: false).stockList[index].symId],
  //   ))
  //       .then((value) {
  //     if (!value!.status!) {
  //       getSelectedStockList();
  //       _socketProvider(listen: false).updateSelectedStock(index, false);
  //       deleteStock = true;
  //     } else {
  //       showDialog(
  //           context: context,
  //           builder: (context) {
  //             return SelectedStockWarningDialog(
  //               warningMessage: value.message!,
  //             );
  //           });
  //     }
  //   });
  //   return deleteStock;
  // }

  Future<void> getSelectedStockList() async {
    isLoading = true;
    SharedPreferences.getInstance().then((pref) {
      SearchRestApiService()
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
    SearchRestApiService()
        .getBseStockNameBySector(GetBseStockNameBySectorRequest(
      stockName: "",
      sector: widget.selectedSector,
      pageNumber: pageNumber,
    ))
        .then((res) {
      try {
        final List<SectorStockSelectedModel> stockListTemp = [];
        for (var i = 0; i < res!.data!.length; i++) {
          bool _isSelected = false;
          if (_selectedStockList.isNotEmpty) {
            for (int j = 0; j < _selectedStockList.length; j++) {
              if (_selectedStockList[j].symId == res.data![i].symId) {
                _isSelected = true;
              }
            }
          }
          stockListTemp.add(
            SectorStockSelectedModel(
              symExchange: res.data![i].symExchange!,
              symGroup: res.data![i].symGroup!,
              symSecurityId: res.data![i].symSecurityId!,
              symId: res.data![i].symId!,
              currentValue: "",
              changeInValue: "",
              percentVariation: "",
              symSymbol: res.data![i].symSecurityId!,
              stockName: res.data![i].symIssuerName!,
              subStockDetail: res.data![i].symSecurityName!,
              isSelected: _isSelected,
            ),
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
    //             .stockList
    //             .length;
    //     i++) {
    //   if (_socketProvider(listen: false)
    //       .stockList[i]
    //       .isSelected) {
    //     stockIdList.add(_socketProvider(listen: false)
    //         .stockList[i]
    //         .symId);
    //   }
    // }
    // progressbar(context);
    final pref = await SharedPreferences.getInstance();
    await SearchRestApiService()
        .addUserStocksDraftList(AddUserStocksDraftRequest(
      regId: pref.getInt("reg_id").toString(),
      stockList: [_socketProvider(listen: false).stockList[index].symId],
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
        await SearchRestApiService().getStockNameList(GetStockNameListRequest(
      sector: widget.selectedSector,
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
      return Consumer<ThemeProvider>(builder: (context, value, child) {
        return Container(
          margin: EdgeInsets.symmetric(vertical: 3, horizontal: 3),
          padding: EdgeInsets.symmetric(horizontal: 5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(7),
            color: value.defaultTheme ? Colors.white : Color(0xFF15181F),
            border: Border.all(
              color: value.defaultTheme ? Colors.black : Colors.white,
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
                        _socketProvider(listen: false).stockList;

                    for (int i = 0; i < stockList.length; i++) {
                      if (stockList[i].symId == selectedStock.symId) {
                        _stockInListExist = true;
                        indexIfExist = i;
                      }
                    }
                    if (_stockInListExist) {
                      await _deleteStockDraftList(selectedStock.symId ?? 0,
                          selectedStock.symSecurityId ?? "", indexIfExist ?? 0);
                    } else {
                      _removeSelectedStock(
                          selectedStock.symId!, selectedStock.symSecurityId!);
                    }
                  },
                  icon: Icon(
                    Icons.remove_circle_outline,
                    color: Colors.red,
                  ))
            ],
          ),
        );
      });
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
                                fontSize: 24,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                              left: 16.0, right: 16, bottom: 8.0),
                          child: Consumer<ThemeProvider>(
                              builder: (context, value, child) {
                            return TextField(
                              // inputFormatters: [
                              //   FilteringTextInputFormatter.deny(RegExp(r'\s')),
                              // ],
                              onChanged: (value) {
                                currentPage = 0;
                                searchingStocKByName(currentPage,
                                    query: textEditingController.text);
                              },
                              textInputAction: TextInputAction.search,
                              controller: textEditingController,
                              decoration: InputDecoration(
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    width: 1,
                                    color: Colors.white,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    width: 0.7,
                                    color: Colors.white,
                                  ),
                                ),
                                hintText: 'Search Stocks',
                                hintStyle: TextStyle(
                                    color: value.defaultTheme
                                        ? Colors.black54
                                        : Colors.white),
                                contentPadding:
                                    EdgeInsets.symmetric(vertical: 10),
                                border: InputBorder.none,
                                prefixIcon: Padding(
                                  padding: EdgeInsets.all(5.0),
                                  child: Icon(
                                    Icons.search,
                                    color: value.defaultTheme
                                        ? Colors.black
                                        : Colors.white,
                                  ),
                                ),
                              ),
                              style: kBodyText,
                            );
                          }),
                        ),
                        _socketProvider(listen: false).stockList.isEmpty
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
                                      : _socketProvider().stockList.isEmpty
                                          ? Center(
                                              child: Text("No Stocks as such"))
                                          : ListView.separated(
                                              itemBuilder: (context, index) {
                                                final pV = double.tryParse(
                                                    _socketProvider()
                                                        .stockList[index]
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
                                                                    horizontal:
                                                                        10,
                                                                    vertical:
                                                                        5),
                                                            decoration: BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            20),
                                                                color: index %
                                                                            2 ==
                                                                        0
                                                                    ? Colors
                                                                        .green
                                                                    : Colors
                                                                        .green),
                                                            child: Text(
                                                              _socketProvider()
                                                                  .stockList[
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
                                                                      .stockList[
                                                                          index]
                                                                      .symSecurityId,
                                                                  style:
                                                                      const TextStyle(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    fontSize:
                                                                        18,
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                  height: 5,
                                                                ),
                                                                Text(_socketProvider()
                                                                    .stockList[
                                                                        index]
                                                                    .stockName),
                                                                // Text(
                                                                //   " (${_socketProvider().stockList[index].percentVariation}%)",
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
                                                                .stockList[
                                                                    index]
                                                                .isSelected
                                                            ? SizedBox()
                                                            : IconButton(
                                                                onPressed:
                                                                    () async {
                                                                  await updateSelectedStockList(
                                                                      index);
                                                                  getSelectedStockList();
                                                                },
                                                                icon: Icon(
                                                                  Icons.add,
                                                                  color: Colors
                                                                      .green,
                                                                ),
                                                              ),
                                                      ),
                                                    ),
                                                  ],
                                                );
                                              },
                                              itemCount: _socketProvider()
                                                  .stockList
                                                  .length,
                                              separatorBuilder:
                                                  (context, index) =>
                                                      const Divider(
                                                color: Colors.white24,
                                              ),
                                            ),
                                ),
                                //expanded
                              )
                      ]),
                    ),
                    if (!isLoading)
                      Consumer<ThemeProvider>(builder: (context, value, child) {
                        return Container(
                          decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(
                                  color: value.defaultTheme
                                      ? Colors.black
                                      : Colors.white),
                            ),
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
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
                                          .stockList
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
                                  constraints: BoxConstraints(
                                      maxHeight:
                                          MediaQuery.of(context).size.height *
                                              0.11),
                                  width:
                                      MediaQuery.of(context).size.width * 0.97,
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
                                        _resetCreationStockList();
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
                        );
                      }),
                  ],
                ),
              ),
              CustomHomePageAppBar(
                backButton: true,
                leadingAction: () {},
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
