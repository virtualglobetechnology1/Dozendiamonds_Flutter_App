import 'package:dozen_diamond/AB_Ladder/stateManagement/buy_sell_provider.dart';
import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZB_accountInfoBar/stateManagement/custom_home_app_bar_provider.dart';
import 'package:dozen_diamond/ZI_Search/stateManagement/socketProvider.dart';
import 'package:dozen_diamond/ZI_Search/widgets/stock_add_query_dialog.dart';
import 'package:dozen_diamond/createLadder/screens/createladderSelectStock.dart';
import 'package:dozen_diamond/createLadder/stateManagement/create_ladder_provider.dart';
import 'package:dozen_diamond/global/constants/device_aspect_ration.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:dozen_diamond/global/services/stock_price_listener.dart';
import 'package:dozen_diamond/global/widgets/responsive_widget.dart';

import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../global/constants/custom_colors_light.dart';
import '../../global/functions/debouncer.dart';
import '../../global/widgets/error_dialog.dart';
import '../../global/widgets/selected_stock_warning_dialog.dart';
import '../../ZI_search/screens/stock_by_sector_page.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../ZI_search/models/add_sector_wise_stock_list.dart';
import '../models/delete_user_stocks_draft_response.dart';
import '../models/get_searching_stocks_by_name_request.dart';
import '../models/get_sector_wise_stock_list_response.dart';
import '../models/get_user_stock_draft_request.dart';
import '../models/get_user_stock_draft_response.dart';
import '../../ZI_search/models/sector_stock_selected_model.dart';
import '../../DD_navigation/widgets/nav_drawer.dart';
import '../models/add_user_stocks_draft_request.dart';
import '../models/delete_user_stocks_draft_request.dart';
import '../services/search_rest_api_service.dart';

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
  Debouncer debouncer = Debouncer(milliSeconds: 500);
  ScrollController _selectedStockScrollController = ScrollController();
  ThemeProvider? _themeProvider;
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  int currentPage = 0;
  bool isLoading = false;
  SocketProvider? _socketProvider;
  SocketProvider? _socketProviderWithoutListener;
  StockPriceListener? _stockPriceListener;
  CreateLadderProvider? _createLadderProvider;
  BuySellProvider? _buySellProvider;
  ApiStateProvider? _apiStateProvider;
  FocusNode _searchBarFocus = FocusNode();
  final textEditingController = TextEditingController();
  bool _isBtnClicked = false;
  GetUserStockDraftResponse _selectedStockList =
      GetUserStockDraftResponse(data: []);
  void _triggerDrawer() {
    _key.currentState!.openDrawer();
  }

  final List<String> filterList = [
    "Select stocks by sector",
    "Select stocks by Name/Ticker",
    "Recommended stocks based on extra cash",
    "Recommended ETF's based on extra cash"
  ];
  final List<SectorWiseStockListModel> sectorWiseStockList = [];

  @override
  void initState() {
    super.initState();
    getSelectedStockList().then((value) {
      searchingStocKByName(currentPage);
    });
    appBarProvider = Provider.of(context, listen: false);
    _buySellProvider = Provider.of(context, listen: false);
    _stockPriceListener = Provider.of(context, listen: false);
    _apiStateProvider = Provider.of(context, listen: false);
    _createLadderProvider = Provider.of(context, listen: false);
    _themeProvider = Provider.of(context, listen: false);
    _sectorWiseStock();
    Future.delayed(Duration.zero).then((value) async {
      await showDialog(
          context: context,
          builder: (ctx) => MediaQuery.of(context).size.width < 768
              ? filterDialogbox(0)
              : filterDialogbox(MediaQuery.of(context).size.width * 0.28),
          barrierDismissible: false);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _socketProvider ??= Provider.of<SocketProvider>(context, listen: false);
    _socketProviderWithoutListener ??=
        Provider.of<SocketProvider>(context, listen: false);
  }

  SocketProvider socketProvider1({bool listen = true}) {
    return Provider.of<SocketProvider>(context, listen: listen);
  }

  void _updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  Future<bool> getHistoricalData(String stockName) async {
    try {
      await _buySellProvider!.getHistoricalDataOfStock(stockName);
      return true;
    } on HttpApiException catch (err) {
      _isBtnClicked = false;
      if (err.errorCode == 404 &&
          err.errorTitle == "The symbol name is not found.") {
        String warningMessage =
            "We're sorry, but the historical data for $stockName is currently unavailable.";
        bool? userDecision = await showDialog(
            context: context,
            builder: (ctx) =>
                StockAddQueryDialog(warningMessage: warningMessage));
        return userDecision ?? false;
      } else {
        restApiErrorDialog(
          context,
          error: err,
          errorAction: ErrorAction.closeDialog,
          apiState: _apiStateProvider!,
        );
        return false;
      }
    }
  }

  void _resetCreationStockList() async {
    try {
      await SearchRestApiService().resetCreationStockList();

      await _createLadderProvider!.getUserStockAndLadder(_stockPriceListener!);
      _createLadderProvider!.updateCeilingBuySellQtyBool = true;
      await Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => CreateLadderSelectStock()));
      await searchingStocKByName(currentPage);
    } on HttpApiException catch (err) {
      restApiErrorDialog(context, error: err, apiState: _apiStateProvider!);
    }
    _isBtnClicked = false;
  }

  Future<void> _sectorWiseStock() async {
    try {
      List<GetSectorWiseStockListResponse>? res =
          await SearchRestApiService().getSectorWiseStockList();
      for (var i = 0; i < res!.length; i++) {
        sectorWiseStockList.add(
          SectorWiseStockListModel(
            stockName: res[i].secName!,
            route: StockBySectorPage(
                refreshProviderState: true,
                selectedSector: res[i].secName!,
                updateIndex: widget.updateIndex),
          ),
        );
      }
      _updateState();
    } on HttpApiException catch (err) {
      restApiErrorDialog(context, error: err, apiState: _apiStateProvider!);
    }
  }

  Widget filterDialogbox(double largeScreenWidth) {
    return Consumer<ThemeProvider>(builder: (context, value, child) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: const EdgeInsets.only(bottom: 5),
          width: largeScreenWidth == 0 ? double.infinity : largeScreenWidth,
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
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(
                      vertical: 20,
                      horizontal: 10,
                    ),
                    child: const Text(
                      "Filters",
                      style: TextStyle(
                        fontSize: 18,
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
                            color: Colors.transparent,
                            child: ListTile(
                              dense: true,
                              trailing: Icon(
                                e == 'Select stocks by sector' ||
                                        e == "Select stocks by Name/Ticker"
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
                                        : e == 'Select stocks by sector' ||
                                                e ==
                                                    "Select stocks by Name/Ticker"
                                            ? Colors.white
                                            : Colors.grey,
                                    fontSize: 16),
                              ),
                              onTap: () async {
                                switch (e) {
                                  case "Select stocks by sector":
                                    {
                                      Navigator.pop(context);
                                      showDialog(
                                          context: context,
                                          builder: (ctx) =>
                                              sectorListDialogBox());
                                      break;
                                    }

                                  case "Select stocks by Name/Ticker":
                                    {
                                      Navigator.pop(context);
                                      break;
                                    }
                                  default:
                                    {
                                      Fluttertoast.showToast(
                                          msg:
                                              'This feature will unlock soon!');
                                    }
                                }
                              },
                            ),
                          ),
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
            width: DeviceAspectRatio(context: context).largeScreenWidth,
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
                                          color: Colors.transparent,
                                          child: ListTile(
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
                                                MaterialPageRoute(
                                                  builder: (_) {
                                                    currentPage = 0;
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
                                            },
                                          ),
                                        ),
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
      final pref = await SharedPreferences.getInstance();

      if (await getHistoricalData(
          _socketProvider!.stockList[index].symSecurityId)) {
        await SearchRestApiService()
            .addUserStocksDraftList(AddUserStocksDraftRequest(
          regId: pref.getInt("reg_id").toString(),
          stockList: [_socketProvider!.stockList[index].symId],
        ));

        Provider.of<StockPriceListener>(context, listen: false)
            .socket!
            .emit('tick');
        await appBarProvider!.fetchUserAccountDetails();
        _socketProviderWithoutListener!.updateSelectedStock(index, true);
        await getSelectedStockList();
        await searchingStocKByName(currentPage,
            query: textEditingController.text);
        _isBtnClicked = false;
      }
    } on HttpApiException catch (err) {
      _isBtnClicked = false;
      restApiErrorDialog(context, error: err, apiState: _apiStateProvider!);
    }
  }

  Future<void> getSelectedStockList() async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();

      GetUserStockDraftResponse? value = await SearchRestApiService()
          .getUserStocksDraftList(GetUserStockDraftRequest(
        regId: pref.getInt("reg_id").toString(),
      ));
      _selectedStockList = value!;
      _updateState();
    } on HttpApiException catch (err) {
      restApiErrorDialog(context, error: err, apiState: _apiStateProvider!);
    }
  }

  Future<void> searchingStocKByName(int pageNumber, {String query = ""}) async {
    try {
      final res = await SearchRestApiService().getSearchingStocksByName(
          GetSearchingStocksByNameRequest(
              pageNumber: pageNumber, stockName: query));

      final List<SectorStockSelectedModel> searchByName = [];
      for (var i = 0; i < res!.data!.length; i++) {
        bool _isSelected = false;
        if (_selectedStockList.data!.isNotEmpty) {
          for (int j = 0; j < _selectedStockList.data!.length; j++) {
            if (_selectedStockList.data![j].symId == res.data![i].symId) {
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

        _socketProviderWithoutListener?.updateSectorList(searchByName);
        if (mounted) {
          setState(() {
            isLoading = false;
          });
        }
      }
    } on HttpApiException catch (err) {
      restApiErrorDialog(context, error: err, apiState: _apiStateProvider!);
    }
  }

  Future<void> _deleteStockDraftList(
      int symId, String symSecurityId, int index) async {
    try {
      final pref = await SharedPreferences.getInstance();
      await SearchRestApiService()
          .deleteUserStocksDraftList(DeleteUserStocksDraftRequest(
        regId: pref.getInt("reg_id").toString(),
        stockList: [_socketProvider!.stockList[index].symId],
        forceDelete: false,
      ));
      await getSelectedStockList();
      await searchingStocKByName(currentPage,
          query: textEditingController.text);
      await appBarProvider!.fetchUserAccountDetails();
      _socketProviderWithoutListener!.updateSelectedStock(index, false);
    } on HttpApiException catch (err) {
      if (err.runtimeType == HttpApiException &&
          err.errorCode == 400 &&
          err.errorTitle ==
              "Funds are allocated to the ladders associated with the requested stock.") {
        restApiErrorDialog(context,
            error: HttpApiException(
                errorCode: 400,
                errorSuggestion:
                    "Deallocate funds from the associated ladders to remove the stock.",
                errorTitle: ""),
            apiState: _apiStateProvider!);
      } else {
        restApiErrorDialog(context, error: err, apiState: _apiStateProvider!);
      }
    }
  }

  Future<void> _removeSelectedStock(int symId, String symSecurityId) async {
    try {
      final pref = await SharedPreferences.getInstance();
      DeleteUserStocksDraftResponse? value = await SearchRestApiService()
          .deleteUserStocksDraftList(DeleteUserStocksDraftRequest(
        regId: pref.getInt("reg_id").toString(),
        stockList: [symId],
      ));

      if (value!.status!) {
        await getSelectedStockList();
        await searchingStocKByName(currentPage,
            query: textEditingController.text);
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
    } on HttpApiException catch (err) {
      if (err.runtimeType == HttpApiException &&
          err.errorCode == 400 &&
          err.errorTitle ==
              "Funds are allocated to the ladders associated with the requested stock.") {
        restApiErrorDialog(context,
            error: HttpApiException(
                errorCode: 400,
                errorSuggestion:
                    "Deallocate funds from the associated ladders to remove the stock.",
                errorTitle: ""),
            apiState: _apiStateProvider!);
      } else {
        restApiErrorDialog(context, error: err, apiState: _apiStateProvider!);
      }
    }
  }

  List<Widget> _selectedStockTag() {
    return _selectedStockList.data!.map((selectedStock) {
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
                      await _deleteStockDraftList(selectedStock.symId!,
                          selectedStock.symSecurityId!, indexIfExist!);
                    } else {
                      _removeSelectedStock(
                          selectedStock.symId!, selectedStock.symSecurityId!);
                    }
                  },
                  icon: Icon(
                    Icons.remove_circle_outline,
                    color: Color.fromARGB(255, 255, 0, 0),
                    size: 22,
                  ))
            ],
          ),
        );
      });
    }).toList();
  }

  Widget searchedStockPaginationBtns() {
    return Container(
      decoration: BoxDecoration(
          border: Border(
        top: BorderSide(color: Colors.white),
      )),
      child: Row(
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

                    searchingStocKByName(currentPage,
                        query: textEditingController.text);
                  }
                },
              ),
            )
          else
            const SizedBox(),
          if (_socketProvider!.stockList.length >= 50)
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

                  searchingStocKByName(currentPage,
                      query: textEditingController.text);
                },
              ),
            )
          else
            const SizedBox()
        ],
      ),
    );
  }

  Widget searchBar() {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        alignment: Alignment.topLeft,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.transparent.withOpacity(0.2),
            borderRadius: BorderRadius.circular(16),
          ),
          child: TextField(
            onChanged: (value) {
              debouncer.run(() {
                currentPage = 0;
                searchingStocKByName(currentPage,
                    query: textEditingController.text);
              });
            },
            focusNode: _searchBarFocus,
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
                  color: _themeProvider!.defaultTheme
                      ? Colors.black54
                      : Colors.white),
              contentPadding: EdgeInsets.symmetric(vertical: 10),
              border: InputBorder.none,
              prefixIcon: Padding(
                padding: EdgeInsets.all(5.0),
                child: Icon(
                  Icons.search,
                  color: _themeProvider!.defaultTheme
                      ? Colors.black
                      : Colors.white,
                ),
              ),
            ),
            style: kBodyText,
          ),
        ),
      ),
    );
  }

  Widget stockFilterDialogBoxBtn(double screenWidth) {
    return InkWell(
      onTap: () async {
        await showDialog(
            context: context,
            builder: (ctx) => filterDialogbox(screenWidth),
            barrierDismissible: false);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Image.asset(
              "lib/global/assets/icons/filter.png",
              height: 22,
              width: 22,
              color: _themeProvider!.defaultTheme ? Colors.black : Colors.white,
            ),
            const SizedBox(
              width: 5,
            ),
          ],
        ),
      ),
    );
  }

  Widget searchedStockListing() {
    return Expanded(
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
                                      borderRadius: BorderRadius.circular(2),
                                      color: Color.fromARGB(90, 4, 7, 170),
                                    ),
                                    child: Text(
                                      _socketProvider!
                                          .stockList[index].symExchange,
                                      style: const TextStyle(
                                          color:
                                              Color.fromARGB(255, 20, 24, 228)),
                                    ),
                                  ),
                                  const SizedBox(width: 20),
                                  Text(
                                    _socketProvider!
                                        .stockList[index].symSecurityId,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      _socketProvider!
                                          .stockList[index].symIssuerName,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Flexible(
                              child: Theme(
                                data: ThemeData(
                                    unselectedWidgetColor: Colors.white),
                                child: _socketProvider!
                                        .stockList[index].isSelected
                                    ? SizedBox(height: 45)
                                    : IconButton(
                                        onPressed: () async {
                                          if (!_isBtnClicked) {
                                            _isBtnClicked = true;
                                            await updateSelectedStockList(
                                                index);
                                          }
                                        },
                                        icon: Icon(
                                          Icons.add,
                                          color: Color.fromARGB(216, 0, 255, 8),
                                        ),
                                      ),
                              ),
                            ),
                          ],
                        );
                      },
                      itemCount: _socketProvider!.stockList.length,
                      separatorBuilder: (context, index) => const Divider(
                        color: Colors.white24,
                        height: 0,
                      ),
                    ),
            ),
    );
  }

  List<Widget> selectedStockListing() {
    return [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Consumer<ThemeProvider>(builder: (context, value, child) {
            return Container(
              margin: EdgeInsets.only(left: 7, top: 10),
              alignment: Alignment.centerLeft,
              child: Text(
                'Selected stocks',
                style: TextStyle(
                    color: value.defaultTheme ? Colors.blue : Color(0xFF0099CC),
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
                  if (!_isBtnClicked) {
                    _isBtnClicked = true;
                    _searchBarFocus.unfocus();
                    textEditingController.clear();
                    _resetCreationStockList();
                  }
                },
                style: ElevatedButton.styleFrom(padding: EdgeInsets.zero),
                child: Text('Next',
                    style: TextStyle(color: Colors.white, fontSize: 17))),
          ),
        ],
      ),
    ];
  }

  Widget mainContent(double screenWidth) {
    return Center(
      child: Container(
        width: screenWidth == 0 ? null : screenWidth,
        child: Column(
          children: [
            SizedBox(
              height: AppBar().preferredSize.height * 1.2,
            ),
            Consumer<ThemeProvider>(builder: (context, value, child) {
              return Row(
                children: [
                  searchBar(),
                  stockFilterDialogBoxBtn(screenWidth),
                ],
              );
            }),
            searchedStockListing(),
            if (!isLoading) searchedStockPaginationBtns(),
            if (_selectedStockList.data!.isNotEmpty) ...selectedStockListing(),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    DeviceAspectRatio deviceAspectRatio =
        new DeviceAspectRatio(context: context);
    return Scaffold(
      key: _key,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      resizeToAvoidBottomInset: false,
      drawer: const NavigationDrawerWidget(),
      body: SafeArea(
        child: Stack(
          children: [
            ResponsiveWidget(
              largeScreen: mainContent(deviceAspectRatio.largeScreenWidth),
              mediumScreen: mainContent(deviceAspectRatio.mediumScreenWidth),
              smallScreen: mainContent(0),
            ),
            MediaQuery.of(context).size.width < 768
                ? CustomHomeAppBarWithProvider(
                    backButton: false,
                    leadingAction: _triggerDrawer,
                  )
                : CustomHomeAppBarWithProvider(
                    backButton: false,
                    leadingAction: _triggerDrawer,
                    widthOfWidget: deviceAspectRatio
                        .largeScreenWidth //these leadingAction button is not working, I have tired making it work, but it isn't.
                    ),
          ],
        ),
      ),
    );
  }
}
