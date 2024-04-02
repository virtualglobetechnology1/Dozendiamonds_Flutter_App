import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZB_accountInfoBar/stateManagement/custom_home_app_bar_provider.dart';
import 'package:dozen_diamond/createLadder/screens/createladderSelectStock.dart';
import 'package:dozen_diamond/global/services/stock_price_listener.dart';

import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../global/widgets/selected_stock_warning_dialog.dart';
import '../../reusableConstantServices/notknown/helper.dart';
import '../../ZI_search/screens/stock_by_sector_page.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../reusableConstantServices/constants/custom_colors_light.dart';
import '../../ZI_search/models/add_sector_wise_stock_list.dart';
import '../models/get_searching_stocks_by_name_request.dart';
import '../models/get_stock_name_list_request.dart';
import '../models/get_user_stock_draft_request.dart';
import '../models/get_user_stock_draft_response.dart';
import '../../ZI_search/models/sector_stock_selected_model.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar.dart';
import '../../DD_navigation/widgets/nav_drawer.dart';
import '../models/add_user_stocks_draft_request.dart';
import '../models/delete_user_stocks_draft_request.dart';
import '../services/search_rest_api_service.dart';
import '../stateManagement/dataProvider.dart';
import '../stateManagement/socketProvider.dart';

class SearchPage extends StatefulWidget {
  final Function updateIndex;
  final bool refreshProviderState;

  const SearchPage(
      {super.key,
      required this.updateIndex,
      required this.refreshProviderState});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  CustomHomeAppBarProvider? appBarProvider;
  ScrollController _selectedStockScrollController = ScrollController();
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  int currentPage = 0;
  bool isLoading = false;
  SocketProvider? _socketProvider;
  SocketProvider? _socketProviderWithoutListener;
  final textEditingController = TextEditingController();
  List<GetUserStockDraftResponse> _selectedStockList = [];
  DataProvider? _dataProvider;
  void _triggerDrawer() {
    _key.currentState!.openDrawer();
  }

  final List<String> filterList = [
    "Select stocks by sector",
    "Select stocks by Name/Ticker",
    "Top gainers",
    "Top losers"
  ];
  final List<SectorWiseStockListModel> sectorWiseStockList = [];
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_dataProvider == null) {
      _dataProvider ??= Provider.of<DataProvider>(context);
      _socketProvider ??= Provider.of<SocketProvider>(context);
      _socketProviderWithoutListener ??=
          Provider.of<SocketProvider>(context, listen: false);
      // searchingStocKByName(currentPage);
    }
  }

  SocketProvider socketProvider1({bool listen = true}) {
    return Provider.of<SocketProvider>(context, listen: listen);
  }

  @override
  void dispose() {
    super.dispose();
    _socketProviderWithoutListener?.unsubscribeStock();
  }

  @override
  void initState() {
    super.initState();
    getSelectedStockList().then((value) {
      searchingStocKByName(currentPage);
    });
    appBarProvider =
        Provider.of<CustomHomeAppBarProvider>(context, listen: false);
    _sectorWiseStock();
    Future.delayed(Duration.zero).then((value) async {
      await showDialog(
        context: context,
        builder: (ctx) => filterDialogbox(),
      );
    });
    // searchingStocKByName(currentPage);
  }

  void _updateState() {
    if (mounted) {
      setState(() {});
    }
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

  Future<void> _sectorWiseStock() async {
    Future.delayed(Duration(seconds: 60), () {
      SearchRestApiService().getSectorWiseStockList().then((res) {
        try {
          // if (mounted) {
          //   setState(() {
          //     isLoading = false;
          //   });
          // }
          for (var i = 0; i < res!.length; i++) {
            sectorWiseStockList.add(
              SectorWiseStockListModel(
                stockName: res[i].secName!,
                route: StockBySectorPage(
                    refreshProviderState: true,
                    selectedSector: res[i].secName!,
                    updateIndex: widget.updateIndex),
                // BankingSectorStockSelectedPage(),
              ),
            );
          }
          _updateState();
        } catch (e) {
          print(e.toString());
        }
      });
    });
    SearchRestApiService().getSectorWiseStockList().then((res) {
      try {
        // if (mounted) {
        //   setState(() {
        //     isLoading = false;
        //   });
        // }
        for (var i = 0; i < res!.length; i++) {
          sectorWiseStockList.add(
            SectorWiseStockListModel(
              stockName: res[i].secName!,
              route: StockBySectorPage(
                  refreshProviderState: true,
                  selectedSector: res[i].secName!,
                  updateIndex: widget.updateIndex),
              // BankingSectorStockSelectedPage(),
            ),
          );
        }
      } catch (e) {
        print(e.toString());
      }
    });
  }

  Widget filterDialogbox() {
    return Consumer<ThemeProvider>(builder: (context, value, child) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: const EdgeInsets.only(bottom: 5),
          width: double.infinity,
          decoration: BoxDecoration(
            color: value.defaultTheme ? Colors.white : Color(0xFF15181F),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white54,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    icon: Icon(Icons.arrow_back,
                        color:
                            value.defaultTheme ? Colors.black : Colors.white),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(
                      vertical: 20,
                      horizontal: 10,
                    ),
                    child: const Text(
                      "Filters",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: filterList
                    .map(
                      (e) => Column(
                        children: [
                          Container(
                            margin: EdgeInsets.zero,
                            // shape: RoundedRectangleBorder(
                            //   borderRadius: BorderRadius.circular(
                            //     0,
                            //   ),
                            // ),
                            // elevation: 20,
                            color: Colors.transparent,
                            child: ListTile(
                              dense: true,
                              trailing: Icon(
                                e == 'Select stocks by sector'
                                    ? Icons.arrow_forward_ios_rounded
                                    : Icons.lock,
                                size: 18,
                                color: value.defaultTheme
                                    ? Colors.black
                                    : Colors.white,
                              ),
                              title: Text(
                                e,
                                style: TextStyle(
                                    color: value.defaultTheme
                                        ? e != 'Select stocks by sector'
                                            ? Colors.grey
                                            : Colors.black
                                        : e != 'Select stocks by sector'
                                            ? Colors.grey
                                            : Colors.white,
                                    fontSize: 16),
                              ),
                              onTap: () async {
                                if (e != 'Select stocks by sector') {
                                  Fluttertoast.showToast(
                                      msg: 'This feature will unlock soon!');
                                  // Navigator.of(context).pop();
                                } else {
                                  Navigator.pop(context);
                                  if (sectorWiseStockList.isEmpty) {
                                    showDialog(
                                        context: context,
                                        builder: (ctx) =>
                                            sectorListDialogBox());
                                  } else {
                                    showDialog(
                                        context: context,
                                        builder: (ctx) =>
                                            sectorListDialogBox());
                                  }

                                  // var testpanda = await showDialog(
                                  //   context: context,
                                  //   builder: (ctx) => SectorWiseStockListDialog(
                                  //       updateIndex: widget.updateIndex,
                                  //       activityContext: widget.activityContext),
                                  // );
                                  // Navigator.of(context).pop(testpanda);
                                  // print("testpanda$testpanda");
                                }
                              },
                            ),
                          ),
                          // const Padding(
                          //   padding: EdgeInsets.symmetric(horizontal: 8.0),
                          //   child: Divider(
                          //     color: Colors.transparent,
                          //     height: 3,
                          //     thickness: 0.5,
                          //   ),
                          // ),
                          const SizedBox(
                            height: 0,
                          ),
                        ],
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget sectorListDialogBox() {
    return StatefulBuilder(
      builder: (context, _localState) {
        if (sectorWiseStockList.isEmpty) {
          _sectorWiseStock().then((value) {
            _localState(() {});
          });
        }

        return Dialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          backgroundColor: const Color(0xff1c1c1c),
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xff1c1c1c),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white54,
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      icon: Icon(
                        Icons.arrow_back,
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 10,
                      ),
                      child: const InkWell(
                        focusColor: Colors.amber,
                        hoverColor: Colors.green,
                        highlightColor: Colors.blue,
                        child: Text(
                          "Select Sector To Continue",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Flexible(
                  child: sectorWiseStockList.isEmpty
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: Colors.white,
                          ),
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.vertical(
                              bottom: Radius.circular(20)),
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: sectorWiseStockList
                                  .map(
                                    (e) => Column(
                                      children: [
                                        Container(
                                          margin: EdgeInsets.zero,
                                          // shape: RoundedRectangleBorder(
                                          //   borderRadius: BorderRadius.circular(
                                          //     0,
                                          //   ),
                                          // ),
                                          // elevation: 20,
                                          color: Colors.transparent,
                                          child: ListTile(
                                            // contentPadding: EdgeInsets.zero,
                                            dense: true,
                                            trailing: const Icon(
                                              Icons.arrow_forward_ios_rounded,
                                              color: Colors.white,
                                              size: 18,
                                            ),
                                            title: Text(
                                              e.stockName,
                                              style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 16),
                                            ),
                                            onTap: () async {
                                              Navigator.pop(context);
                                              await Navigator.of(context).push(
                                                // widget.activityContext,
                                                MaterialPageRoute(
                                                  builder: (_) {
                                                    currentPage = 1;
                                                    isLoading = true;
                                                    return e.route;
                                                  },
                                                ),
                                              );
                                              getSelectedStockList()
                                                  .then((value) {
                                                searchingStocKByName(
                                                    currentPage);
                                              });
                                              // Navigator.of(context).pop(test);
                                              // print("test$test");
                                            },
                                          ),
                                        ),
                                        // ElevatedButton(onPressed: _sectorWiseStock, child: Text("hi")),
                                        // const SizedBox(
                                        //   height: 0,
                                        // ),
                                        // const Padding(
                                        //   padding: EdgeInsets.symmetric(horizontal: 8.0),
                                        //   child: Divider(
                                        //     color: Colors.transparent,
                                        //     height: 0,
                                        //     thickness: 0.5,
                                        //   ),
                                        // )
                                      ],
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> updateSelectedStockList(int index) async {
    try {
      // setState(() {
      //   // isLoading = true;
      // });
      final pref = await SharedPreferences.getInstance();
      await SearchRestApiService()
          .addUserStocksDraftList(AddUserStocksDraftRequest(
        regId: pref.getInt("reg_id").toString(),
        stockList: [_socketProvider!.stockList[index].symId],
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
          Provider.of<StockPriceListener>(context, listen: false)
              .socket!
              .emit('tick');
          appBarProvider!.fetchUserAccountDetails();
          _socketProviderWithoutListener!.updateSelectedStock(index, true);
          getSelectedStockList();
        }
      });
      // setState(() {
      // isLoading = false;
      // });
    } catch (e) {
      // setState(() {
      // isLoading = false;
      // });
      showCustomAlertDialogFromHelper(context, e.toString());
    }
  }

  Future<void> getSelectedStockList() async {
    SharedPreferences.getInstance().then((pref) {
      SearchRestApiService()
          .getUserStocksDraftList(GetUserStockDraftRequest(
        regId: pref.getInt("reg_id").toString(),
      ))
          .then((value) {
        _selectedStockList = value!;
        _updateState();
      });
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
      stockList: [_socketProvider!.stockList[index].symId],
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

  Future<void> searchingStocKByName(int pageNumber, {String query = ""}) async {
    try {
      setState(() {
        // isLoading = true;
      });
      final res = await SearchRestApiService().getSearchingStocksByName(
          GetSearchingStocksByNameRequest(
              pageNumber: pageNumber, stockName: query));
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
            stockName: "",
            subStockDetail: "",
            symSymbol: "",
            isInProfit: false,
            isSelected: _isSelected,
            symId: int.tryParse(res.data![i].symId.toString()) ?? 0,
            symExchange: res.data![i].symExchange ?? "",
            symGroup: res.data![i].symGroup ?? "",
            symIssuerName: res.data![i].symIssuerName ?? "",
            symSecurityId: res.data![i].symSecurityId ?? "",
          ));
        }
        _socketProviderWithoutListener?.updateSectorList(searchByName);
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

  Future<void> getStockList(int pageNunmber) async {
    setState(() {
      isLoading = true;
    });
    final res =
        await SearchRestApiService().getStockNameList(GetStockNameListRequest(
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
              subStockDetail: res[i].symSecurityName!),
        );
      }
      _socketProvider?.updateSectorList(stockListTemp);
      _socketProvider?.initSocket();
      Future.delayed(const Duration(milliseconds: 300)).then((value) {
        _socketProvider?.emitStock();
      });
    } catch (e) {
      print(e.toString());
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
        print("here comes the data ${value.data}");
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

  List<Widget> _selectedStockTag() {
    return _selectedStockList.map((selectedStock) {
      return Consumer<ThemeProvider>(builder: (context, value, child) {
        return Container(
          margin: EdgeInsets.symmetric(vertical: 3, horizontal: 3),
          padding: EdgeInsets.only(
            right: 5,
            left: 5,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(7),
            border: Border.all(
                color: value.defaultTheme ? Colors.black : Colors.white),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(selectedStock.symSecurityId!),
              SizedBox(
                width: 2,
              ),
              IconButton(
                  constraints: BoxConstraints(
                      maxHeight: 35, minHeight: 35, minWidth: 30, maxWidth: 30),
                  padding: EdgeInsets.zero,
                  onPressed: () async {
                    bool _stockInListExist = false;
                    int? indexIfExist;

                    List<SectorStockSelectedModel> stockList =
                        _socketProvider!.stockList;

                    for (int i = 0; i < stockList.length; i++) {
                      if (stockList[i].symId == selectedStock.symId) {
                        _stockInListExist = true;
                        indexIfExist = i;
                      }
                    }
                    if (_stockInListExist) {
                      await _deleteStockDraftList(
                          selectedStock.symId!,
                          selectedStock.symSecurityId!,
                          indexIfExist!); // why call _deleteStockDraftList
                    } else {
                      _removeSelectedStock(
                          selectedStock.symId!,
                          selectedStock
                              .symSecurityId!); // why call _removeSelectedStock
                    }
                  },
                  icon: Icon(
                    Icons.remove_circle_outline,
                    color: Colors.red,
                    size: 22,
                  ))
            ],
          ),
        );
      });
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _key,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      resizeToAvoidBottomInset: false,
      // appBar: AppBar(
      //   elevation: 0,
      //   backgroundColor: const Color(0xFF15181F),
      //   centerTitle: true,
      //   title: const Text("Search Stocks"),
      //   leading: IconButton(
      //     icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
      //     onPressed: () {
      //       Navigator.of(context).pop(true);
      //     },
      //   ),
      // ),
      drawer: const NavigationDrawerWidget(),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                SizedBox(
                  height: AppBar().preferredSize.height * 1.2,
                ),
                Consumer<ThemeProvider>(builder: (context, value, child) {
                  return Row(
                    children: [
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 20),
                          alignment: Alignment.topLeft,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.transparent.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: TextField(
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
                            ),
                          ),
                        ),
                      )
                      //   // IconButton(
                      //   //   onPressed: () {
                      //   //     showSearch(
                      //   //         context: context,
                      //   //         delegate: CustomSearchDelegate());
                      //   //   },
                      //   //   icon: const Icon(
                      //   //     Icons.search,
                      //   //     color: Colors.white,
                      //   //   ),
                      //   // ),
                      // ),
                      ,
                      InkWell(
                        onTap: () async {
                          await showDialog(
                              context: context,
                              builder: (ctx) => filterDialogbox());
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20.0, vertical: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Image.asset(
                                "lib/global/assets/icons/filter.png",
                                height: 22,
                                width: 22,
                                color: value.defaultTheme
                                    ? Colors.black
                                    : Colors.white,
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                }),
                Expanded(
                  child: _socketProvider!.stockList.isEmpty
                      ? Container(
                          margin: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.25),
                          child: Text(
                            "Does not match any result",
                          ),
                        )
                      : Padding(
                          padding: const EdgeInsets.only(
                              left: 20.0, right: 20, top: 20, bottom: 5),
                          child: isLoading
                              ? const Center(
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                  ),
                                )
                              : ListView.separated(
                                  itemBuilder: (context, index) {
                                    return Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          flex: 3,
                                          child: Row(
                                            children: [
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 10,
                                                        vertical: 5),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(20),
                                                  color: index % 2 == 0
                                                      ? Colors.green
                                                      : Colors.green,
                                                ),
                                                child: Text(
                                                  _socketProvider!
                                                      .stockList[index]
                                                      .symExchange,
                                                  style: const TextStyle(),
                                                ),
                                              ),
                                              const SizedBox(width: 20),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      _socketProvider!
                                                          .stockList[index]
                                                          .symSecurityId,
                                                      style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 18,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 5),
                                                    Text(
                                                      _socketProvider!
                                                          .stockList[index]
                                                          .symIssuerName,
                                                    ),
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
                                            child: _socketProvider!
                                                    .stockList[index].isSelected
                                                ? SizedBox()
                                                // IconButton(
                                                //     onPressed: () async {
                                                //       await _deleteStockDraftList(
                                                //           index);
                                                //     },
                                                //     icon: Icon(
                                                //       Icons
                                                //           .remove_circle_outline,
                                                //       color: Colors.red,
                                                //     ),
                                                //   )
                                                : IconButton(
                                                    onPressed: () async {
                                                      await updateSelectedStockList(
                                                          index);
                                                    },
                                                    icon: Icon(
                                                      Icons.add,
                                                      color: Colors.green,
                                                    ),
                                                  ),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                  itemCount: _socketProvider!.stockList.length,
                                  separatorBuilder: (context, index) =>
                                      const Divider(
                                    color: Colors.white24,
                                  ),
                                ),
                        ),
                ),
                if (!isLoading)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (currentPage > 0)
                        Container(
                          margin: const EdgeInsets.only(left: 40, bottom: 0),
                          child: InkWell(
                            child: const Icon(
                              Icons.keyboard_double_arrow_left_outlined,
                              textDirection: TextDirection.rtl,
                              color: Colors.blue,
                              size: 40,
                            ),
                            onTap: () async {
                              if (currentPage > 0) {
                                isLoading = true;
                                _updateState();
                                currentPage -= 1;
                                await _socketProviderWithoutListener
                                    ?.unsubscribeStock();
                                searchingStocKByName(currentPage,
                                    query: textEditingController.text);
                              }
                            },
                          ),
                        )
                      else
                        const SizedBox(),
                      if (_socketProvider!.stockList.length >= 10)
                        Container(
                          margin: const EdgeInsets.only(right: 40, bottom: 0),
                          child: InkWell(
                            child: const Icon(
                              Icons.keyboard_double_arrow_right_outlined,
                              color: Colors.blue,
                              size: 40,
                            ),
                            onTap: () async {
                              isLoading = true;
                              _updateState();
                              currentPage += 1;
                              await _socketProviderWithoutListener
                                  ?.unsubscribeStock();
                              searchingStocKByName(currentPage,
                                  query: textEditingController.text);
                            },
                          ),
                        )
                      else
                        const SizedBox()
                    ],
                  ),
                if (_selectedStockList.isNotEmpty) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Consumer<ThemeProvider>(builder: (context, value, child) {
                        return Container(
                          margin: EdgeInsets.only(left: 20, top: 10),
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Selected stocks',
                            style: TextStyle(
                                color: value.defaultTheme
                                    ? Colors.blue
                                    : Colors.cyan,
                                fontSize: 17),
                          ),
                        );
                      }),
                    ],
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Container(
                    constraints: BoxConstraints(
                        maxHeight: MediaQuery.of(context).size.height * 0.11),
                    width: MediaQuery.of(context).size.width * 0.97,
                    child: RawScrollbar(
                      thumbColor: Colors.blue,
                      controller: _selectedStockScrollController,
                      radius: Radius.circular(10),
                      thumbVisibility: true,
                      child: SingleChildScrollView(
                        controller: _selectedStockScrollController,
                        padding: EdgeInsets.zero,
                        scrollDirection: Axis.vertical,
                        child: Wrap(children: _selectedStockTag()),
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        margin: EdgeInsets.only(right: 10, top: 10, bottom: 5),
                        alignment: Alignment.centerLeft,
                        child: ElevatedButton(
                            onPressed: () async {
                              _resetCreationStockList();
                              // Navigator.of(context).push(MaterialPageRoute(
                              //   builder: (context) => CreateLadderSelectStock(),
                              //   // BottomNavigationbar(
                              //   //   enableBackButton: false,
                              //   //   enableMenuButton: true,
                              //   //   switchIndex: 1,
                              //   // ),
                              // ));
                              // Navigator.of(context).pop();
                            },
                            style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.zero),
                            child: Text('Next',
                                style: TextStyle(
                                    color: Colors.white, fontSize: 17))),
                      ),
                    ],
                  ),
                ],
              ],
            ),
            CustomHomeAppBarWithProvider(
              backButton: false,
              leadingAction:
                  _triggerDrawer, //these leadingAction button is not working, I have tired making it work, but it isn't.
            ),
          ],
        ),
      ),
      // floatingActionButton: check.isNotEmpty
      //     ? FloatingActionButton.extended(
      //         backgroundColor: const Color(0xff2596be),
      //         elevation: 20,
      //         onPressed: () async {
      //           await updateSelectedStockList();
      //           Navigator.of(context).pop();
      //           widget.updateIndex(1);
      //         },
      //         label: const Text("Continue"),
      //       )
      //     : const SizedBox(),
    );
  }
}
