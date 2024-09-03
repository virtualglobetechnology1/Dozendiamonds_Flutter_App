import 'package:dozen_diamond/AB_Ladder/stateManagement/buy_sell_provider.dart';
import 'package:dozen_diamond/Settings/stateManagement/theme_provider.dart';
import 'package:dozen_diamond/ZB_accountInfoBar/stateManagement/custom_home_app_bar_provider.dart';

import 'package:dozen_diamond/ZI_Search/models/get_bse_stock_name_by_sector_request.dart';
import 'package:dozen_diamond/ZI_Search/stateManagement/socketProvider.dart';
import 'package:dozen_diamond/createLadder/screens/createladderSelectStock.dart';
import 'package:dozen_diamond/createLadder/stateManagement/create_ladder_provider.dart';
import 'package:dozen_diamond/global/constants/device_aspect_ration.dart';
import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';
import 'package:dozen_diamond/global/models/http_api_exception.dart';
import 'package:dozen_diamond/global/services/stock_price_listener.dart';
import 'package:dozen_diamond/login/constants/loginStyleConstants.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../global/functions/debouncer.dart';
import '../models/delete_user_stocks_draft_response.dart';
import '../models/get_searching_stocks_by_name_response.dart';
import '../models/get_stock_name_list_request.dart';
import '../../ZI_search/models/sector_stock_selected_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/selected_stock_list_request.dart';
import '../models/selected_stock_list_respone.dart';
import '../../DD_navigation/widgets/nav_drawer.dart';
import '../../global/widgets/selected_stock_warning_dialog.dart';
import '../models/add_stocks_to_selected_stock_list_request.dart';
import '../models/delete_user_stocks_draft_request.dart';
import '../services/search_rest_api_service.dart';
import '../widgets/stock_add_query_dialog.dart';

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
  Debouncer debouncer = Debouncer(milliSeconds: 500);
  CustomHomeAppBarProvider? appBarProvider;
  SocketProvider? _socketProviderWithoutListener;
  CreateLadderProvider? _createLadderProvider;
  StockPriceListener? _stockPriceListener;
  BuySellProvider? _buySellProvider;
  FocusNode _searchBarFocus = FocusNode();
  bool _isBtnClicked = false;
  SocketProvider _socketProvider({bool listen = true}) {
    return Provider.of<SocketProvider>(context, listen: false);
  }

  final textEditingController = TextEditingController();
  bool isLoading = true;
  int currentPage = 0;
  int currentPage1 = 0;
  List<int> stockIdList = [];
  SelectedStockListResponse? _selectedStockList;

  @override
  void initState() {
    super.initState();

    _buySellProvider = Provider.of(context, listen: false);
    _socketProviderWithoutListener = Provider.of(context, listen: false);
    _stockPriceListener = Provider.of(context, listen: false);
    appBarProvider = Provider.of(context, listen: false);
    _createLadderProvider = Provider.of(context, listen: false);
    callInitialApi();
  }

  void callInitialApi() async {
    try {
      await getSelectedStockList();
      print("the await function is executed");
    } on HttpApiException catch (err) {
      print(err);
    } finally {
      print("in the finally block");
    }
  }

  Future<bool> getHistoricalData(String stockName) async {
    try {
      await _buySellProvider!.getHistoricalDataOfStock(stockName);
      print("await function is exceuted");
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
        return false;
      }
    } finally {
      print("in the finally block");
    }
  }

  Future<void> searchingStocKByName(int pageNumber, {String query = ""}) async {
    try {
      final res = await SearchRestApiService().getBseStockNameBySector(
          GetBseStockNameBySectorRequest(
              pageNumber: pageNumber,
              stockName: query,
              sector: widget.selectedSector));
      print("await block is exceuted");
      final List<SectorStockSelectedModel> searchByName = [];
      for (var i = 0; i < res!.data!.length; i++) {
        bool _isSelected = false;
        if (_selectedStockList!.data!.isNotEmpty) {
          for (int j = 0; j < _selectedStockList!.data!.length; j++) {
            if (_selectedStockList!.data![j].symId == res.data![i].symId) {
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
    } on HttpApiException catch (err) {
      _isBtnClicked = false;
      print(err);
    } finally {
      print("in the finally block");
    }
  }

  Future<void> _removeSelectedStock(int symId, String symSecurityId) async {
    try {
      // final pref = await SharedPreferences.getInstance();
      await SearchRestApiService()
          .deleteStockFromSelectedStockList(
              DeleteStockFromSelectedStockListRequest(stockId: symId
                  // regId: pref.getInt("reg_id").toString(),
                  // stockList: [symId],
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
      print("await operation performed");
    } on HttpApiException catch (err) {
      _isBtnClicked = false;
      print(err);
    } finally {
      print("in the finally block");
    }
  }

  Future<void> _resetCreationStockList() async {
    try {
      await SearchRestApiService().resetCreationStockList();

      await _createLadderProvider!.getUserStockAndLadder(_stockPriceListener!);
      await Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => CreateLadderSelectStock()));
      _isBtnClicked = false;
      await searchingStocKByName(0);
      print("await operations done");
    } on HttpApiException catch (err) {
      print(err);
    } finally {
      print("in the finally block");
    }
  }

  Future<void> _deleteStockDraftList(
      int symId, String symSecurityId, int index) async {
    try {
      // final pref = await SharedPreferences.getInstance();
      DeleteStockFromSelectedStockListResponse? value =
          await SearchRestApiService().deleteStockFromSelectedStockList(
              DeleteStockFromSelectedStockListRequest(stockId: symId
                  // regId: pref.getInt("reg_id").toString(),
                  // stockList: [_socketProvider().stockList[index].symId],
                  // forceDelete: false,
                  ));
      print("sync operation done");

      if (value!.status!) {
        await getSelectedStockList();
        await appBarProvider!.fetchUserAccountDetails();
        _socketProviderWithoutListener!.updateSelectedStock(index, false);
      } else {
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
    } on HttpApiException catch (err) {
      _isBtnClicked = false;
      print(err);
    } finally {
      print("in the finally block");
    }
  }

  Future<void> getSelectedStockList() async {
    try {
      // isLoading = true;
      SharedPreferences pref = await SharedPreferences.getInstance();

      SelectedStockListResponse? value = await SearchRestApiService()
          .getSelectedStockList(SelectedStockListRequest(
        regId: pref.getInt("reg_id").toString(),
      ));

      _selectedStockList = value!;
      // await _bseStockNameList(currentPage);
      await searchingStocKByName(currentPage,
          query: textEditingController.text);
    } catch (err) {
      _isBtnClicked = false;
      print(err);
    }
  }

  Future<void> _bseStockNameList(int pageNumber) async {
    try {
      if (mounted) {
        setState(() {
          // isLoading = true;
        });
      }
      GetSearchingStocksByNameResponse? res = await SearchRestApiService()
          .getBseStockNameBySector(GetBseStockNameBySectorRequest(
        stockName: "",
        sector: widget.selectedSector,
        pageNumber: pageNumber,
      ));

      print("the await function is executed");
      final List<SectorStockSelectedModel> stockListTemp = [];
      for (var i = 0; i < res!.data!.length; i++) {
        bool _isSelected = false;
        if (_selectedStockList!.data!.isNotEmpty) {
          for (int j = 0; j < _selectedStockList!.data!.length; j++) {
            if (_selectedStockList!.data![j].symId == res.data![i].symId) {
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
      Future.delayed(const Duration(milliseconds: 300)).then((value) {
        if (mounted) {
          setState(() {
            // isLoading = false;
          });
        }
      });
    } on HttpApiException catch (err) {
      print(err);
    } finally {
      print("In the finally block");
    }
  }

  Future<void> updateSelectedStockList(int index) async {
    try {
      if (await getHistoricalData(
          _socketProvider(listen: false).stockList[index].symSecurityId)) {
        await SearchRestApiService()
            .addStockToSelectedStockList(AddStocksToSelectedStockListRequest(
          stockList: [_socketProvider(listen: false).stockList[index].symId],
        ));
        print("all the await is executed");
        _socketProvider(listen: false).updateSelectedStock(index, true);
        _isBtnClicked = false;
      }
    } on HttpApiException catch (err) {
      print(err);
    } finally {
      print("In the finally block");
    }
  }

  Future<void> getStockList(int pageNunmber) async {
    try {
      setState(() {
        // isLoading = true;
      });
      getSelectedStockList();
      final res =
          await SearchRestApiService().getStockNameList(GetStockNameListRequest(
        sector: widget.selectedSector,
        pageNumber: pageNunmber,
      ));
      print("got the awaitted res");
      if (mounted) {
        setState(() {
          // isLoading = false;
        });
      }
      final List<SectorStockSelectedModel> stockListTemp = [];
      for (var i = 0; i < res!.length; i++) {
        bool _isSelected = false;
        if (_selectedStockList!.data!.isNotEmpty) {
          for (int j = 0; j < _selectedStockList!.data!.length; j++) {
            if (_selectedStockList!.data![j].symId == res[i].symId) {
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
    } on HttpApiException catch (err) {
      print(err);
    } finally {
      print("in the finally block");
    }
  }

  List<Widget> _selectedStockTag() {
    return _selectedStockList!.data!.map((selectedStock) {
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

  Widget _selectStockTitle() {
    return Align(
      alignment: Alignment.topLeft,
      child: Container(
        margin: const EdgeInsets.fromLTRB(20, 20, 0, 10),
        child: Text(
          'Select Stocks (${widget.selectedSector})',
          style: const TextStyle(
            fontSize: 18,
          ),
        ),
      ),
    );
  }

  Widget _stocksSearchBar() {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16, bottom: 8.0),
      child: Consumer<ThemeProvider>(builder: (context, value, child) {
        return TextField(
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
                color: value.defaultTheme ? Colors.black54 : Colors.white),
            contentPadding: EdgeInsets.symmetric(vertical: 10),
            border: InputBorder.none,
            prefixIcon: Padding(
              padding: EdgeInsets.all(5.0),
              child: Icon(
                Icons.search,
                color: value.defaultTheme ? Colors.black : Colors.white,
              ),
            ),
          ),
          style: kBodyText,
        );
      }),
    );
  }

  Widget _noStockAvailableUI() {
    return Container(
      margin: EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.25),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text("No Stocks Available"),
          ),
        ],
      ),
    );
  }

  Widget _stockUI(SectorStockSelectedModel stockData, int index) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          flex: 3,
          child: Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2),
                    color: Color.fromARGB(90, 4, 7, 170)),
                child: Text(
                  stockData.symExchange,
                  style:
                      const TextStyle(color: Color.fromARGB(255, 20, 24, 228)),
                ),
              ),
              const SizedBox(
                width: 20,
              ),
              Text(
                stockData.symSecurityId,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                  child: Text(
                stockData.stockName,
                style: TextStyle(overflow: TextOverflow.ellipsis),
              )),
            ],
          ),
        ),
        Flexible(
          child: Theme(
            data: ThemeData(unselectedWidgetColor: Colors.white),
            child: stockData.isSelected
                ? SizedBox(height: 45)
                : IconButton(
                    onPressed: () async {
                      if (!_isBtnClicked) {
                        _isBtnClicked = true;
                        await updateSelectedStockList(index);
                        getSelectedStockList();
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
  }

  Widget _paginationBtns() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (currentPage >= 1)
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
                if (currentPage >= 1) {
                  currentPage -= 1;

                  getSelectedStockList();
                }
              },
            ),
          )
        else
          const SizedBox(),
        if (_socketProvider(listen: false).stockList.length >= 10)
          Container(
            margin: const EdgeInsets.only(right: 40, bottom: 0),
            child: InkWell(
              child: const Icon(
                Icons.keyboard_double_arrow_right_outlined,
                color: Colors.blue,
                size: 40,
              ),
              onTap: () async {
                currentPage += 1;

                getSelectedStockList();
              },
            ),
          )
        else
          const SizedBox()
      ],
    );
  }

  Widget _selectedStocksTitle() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          margin: EdgeInsets.only(left: 7, top: 1),
          alignment: Alignment.centerLeft,
          child: Text(
            'Selected stocks',
            style: TextStyle(color: Color(0xFF0099CC), fontSize: 17),
          ),
        ),
      ],
    );
  }

  Widget _createLadderProcessBtn() {
    return Container(
      margin: EdgeInsets.only(right: 10, top: 5, bottom: 10),
      alignment: Alignment.centerRight,
      child: ElevatedButton(
          onPressed: () async {
            _searchBarFocus.unfocus();
            textEditingController.clear();
            if (!_isBtnClicked) {
              _isBtnClicked = true;

              _resetCreationStockList();
            }
          },
          style: ElevatedButton.styleFrom(padding: EdgeInsets.zero),
          child: Text('Next',
              style: TextStyle(color: Colors.white, fontSize: 17))),
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = screenWidthRecognizer(context);
    return WillPopScope(
      onWillPop: () async {
        if (widget.refreshProviderState == true) {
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
              Center(
                child: Container(
                  width: screenWidth,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 60.0),
                    child: Column(
                      children: [
                        Expanded(
                          child: Column(children: [
                            Align(
                              alignment: Alignment.topLeft,
                              child: Container(
                                margin:
                                    const EdgeInsets.fromLTRB(20, 20, 0, 10),
                                child: Text(
                                  'Select Stocks (${widget.selectedSector})',
                                  style: const TextStyle(
                                    fontSize: 18,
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
                                  onChanged: (value) {
                                    debouncer.run(() {
                                      currentPage = 0;
                                      searchingStocKByName(currentPage,
                                          query: textEditingController.text);
                                    });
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
                                        top:
                                            MediaQuery.of(context).size.height *
                                                0.25),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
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
                                                  child:
                                                      Text("No Stocks as such"))
                                              : ListView.separated(
                                                  itemBuilder:
                                                      (context, index) {
                                                    final pV = double.tryParse(
                                                        _socketProvider()
                                                            .stockList[index]
                                                            .percentVariation);
                                                    return _stockUI(
                                                        _socketProvider()
                                                            .stockList[index],
                                                        index);
                                                  },
                                                  itemCount: _socketProvider()
                                                      .stockList
                                                      .length,
                                                  separatorBuilder:
                                                      (context, index) =>
                                                          const Divider(
                                                    color: Colors.white24,
                                                    height: 0,
                                                  ),
                                                ),
                                    ),
                                    //expanded
                                  )
                          ]),
                        ),
                        if (!isLoading)
                          Consumer<ThemeProvider>(
                              builder: (context, value, child) {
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
                                            },
                                          ),
                                        )
                                      else
                                        const SizedBox()
                                    ],
                                  ),
                                  if (_selectedStockList!.data!.isNotEmpty) ...[
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          margin:
                                              EdgeInsets.only(left: 7, top: 1),
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            'Selected stocks',
                                            style: TextStyle(
                                                color: Colors.cyan,
                                                fontSize: 17),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Container(
                                      constraints: BoxConstraints(
                                          maxHeight: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.11),
                                      width: MediaQuery.of(context).size.width *
                                          0.97,
                                      child: SingleChildScrollView(
                                        padding: EdgeInsets.zero,
                                        scrollDirection: Axis.vertical,
                                        child:
                                            Wrap(children: _selectedStockTag()),
                                      ),
                                    ),
                                    Container(
                                      margin: EdgeInsets.only(
                                          right: 10, top: 5, bottom: 10),
                                      alignment: Alignment.centerRight,
                                      child: ElevatedButton(
                                          onPressed: () async {
                                            if (!_isBtnClicked) {
                                              _isBtnClicked = true;
                                              _resetCreationStockList();
                                            }
                                          },
                                          style: ElevatedButton.styleFrom(
                                              padding: EdgeInsets.zero),
                                          child: Text('Next',
                                              style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 17))),
                                    ),
                                  ],
                                ],
                              ),
                            );
                          }),
                      ],
                    ),
                  ),
                ),
              ),
              CustomHomeAppBarWithProvider(
                  backButton: true,
                  widthOfWidget:
                      screenWidth //these leadingAction button is not working, I have tired making it work, but it isn't.
                  )
            ],
          ),
        ),
      ),
    );
  }
}
