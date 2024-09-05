import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dozen_diamond/ZI_Search/models/ticker_model.dart';

import '../../global/functions/debouncer.dart';
import '../../global/models/http_api_exception.dart';
import '../../global/services/stock_price_listener.dart';
import '../../global/widgets/selected_stock_warning_dialog.dart';
import 'package:dozen_diamond/ZI_Search/models/add_sector_wise_stock_list.dart';
import 'package:dozen_diamond/ZI_Search/models/add_stocks_to_selected_stock_list_request.dart';
import 'package:dozen_diamond/ZI_Search/models/delete_user_stocks_draft_request.dart';
import 'package:dozen_diamond/ZI_Search/models/delete_user_stocks_draft_response.dart';
import 'package:dozen_diamond/ZI_Search/models/get_bse_stock_name_by_sector_request.dart';
import 'package:dozen_diamond/ZI_Search/models/get_searching_stocks_by_name_request.dart';
import 'package:dozen_diamond/ZI_Search/models/get_searching_stocks_by_name_response.dart';
import 'package:dozen_diamond/ZI_Search/models/sector_response.dart';
import 'package:dozen_diamond/ZI_Search/models/get_stock_name_list_request.dart';
import 'package:dozen_diamond/ZI_Search/models/selected_stock_list_request.dart';
import 'package:dozen_diamond/ZI_Search/models/selected_stock_list_respone.dart';
import 'package:dozen_diamond/ZI_Search/models/selected_stock_model.dart';
import 'package:dozen_diamond/ZI_Search/screens/stock_by_sector_page.dart';
import 'package:dozen_diamond/ZI_Search/services/search_rest_api_service.dart';
import 'package:dozen_diamond/ZI_Search/widgets/stock_add_query_dialog.dart';

class SearchProvider extends ChangeNotifier {
  List<TickerModel> _tickerList = [];

  List<TickerModel> get tickerList => _tickerList;

  set tickerList(List<TickerModel> value) {
    _tickerList = value;
    notifyListeners();
  }

  List<TickerModel> _sectorTickerList = [];

  List<TickerModel> get sectorTickerList => _sectorTickerList;

  set sectorTickerList(List<TickerModel> value) {
    _sectorTickerList = value;
    notifyListeners();
  }

  Debouncer _debouncer = Debouncer(milliSeconds: 500);

  Debouncer get debouncer => _debouncer;

  set debouncer(Debouncer value) {
    _debouncer = value;
    notifyListeners();
  }

  ScrollController _selectedStockScrollController = ScrollController();

  ScrollController get selectedStockScrollController =>
      _selectedStockScrollController;

  set selectedStockScrollController(ScrollController value) {
    _selectedStockScrollController = value;
    notifyListeners();
  }

  int _currentPage = 0;

  int get currentPage => _currentPage;

  set currentPage(int value) {
    _currentPage = value;
    notifyListeners();
  }

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  FocusNode _searchBarFocus = FocusNode();

  FocusNode get searchBarFocus => _searchBarFocus;

  set searchBarFocus(FocusNode value) {
    _searchBarFocus = value;
    notifyListeners();
  }

  final _textEditingController = TextEditingController();

  get textEditingController => _textEditingController;

  set textEditingController(value) {
    _textEditingController.text = value;
    notifyListeners();
  }

  bool _isBtnClicked = false;

  bool get isBtnClicked => _isBtnClicked;

  set isBtnClicked(bool value) {
    _isBtnClicked = value;
    notifyListeners();
  }

  SelectedStockListResponse _selectedStockList = SelectedStockListResponse();

  SelectedStockListResponse get selectedStockList => _selectedStockList;

  set selectedStockList(SelectedStockListResponse value) {
    _selectedStockList = value;
  }

  List<String> _filterList = [
    "Select stocks by sector",
    "Select stocks by Name/Ticker",
    "Recommended stocks based on extra cash",
    "Recommended ETF's based on extra cash"
  ];

  List<String> get filterList => _filterList;

  set filterList(List<String> value) {
    _filterList = value;
    notifyListeners();
  }

  List<SectorWiseStockListModel> _sectorList = [];

  List<SectorWiseStockListModel> get sectorList => _sectorList;

  set sectorList(List<SectorWiseStockListModel> value) {
    _sectorList = value;
    notifyListeners();
  }

  int _currentSectorPage = 0;

  int get currentSectorPage => _currentSectorPage;

  set currentSectorPage(int value) {
    _currentSectorPage = value;
    notifyListeners();
  }

  List<int> _tickerIdList = [];

  List<int> get tickerIdList => _tickerIdList;

  set tickerIdList(List<int> value) {
    _tickerIdList = value;
    notifyListeners();
  }

  void updateSectorList(List<TickerModel> tempList) {
    tickerList = tempList;
    notifyListeners();
  }

  void updateSelectedStock(int index, bool isStockSelected) {
    tickerList[index].isSelected = isStockSelected;
    notifyListeners();
  }

  void removeFromList(int index) {
    tickerList.removeAt(index);
    notifyListeners();
  }

  void clearList() {
    tickerList.clear();
    notifyListeners();
  }

  Future<void> getSectorList() async {
    try {
      List<SectorResponse>? res = await SearchRestApiService().getSectorList();

      isLoading = false;

      for (var i = 0; i < res!.length; i++) {
        sectorList.add(
          SectorWiseStockListModel(
            stockName: res[i].secName!,
            route: StockBySectorPage(
              refreshProviderState: true,
              selectedSector: res[i].secName!,
            ),
          ),
        );
      }
      // updateState();
    } on HttpApiException catch (err) {
      print(err);
    } finally {
      print("In the finally statement");
    }
  }

  Future<bool> getHistoricalData(String stockName, BuildContext context) async {
    try {
      // await _buySellProvider!.getHistoricalDataOfStock(stockName);
      print("await statment is executed");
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
        print(err);
        return false;
      }
    } finally {
      print("finally is executed");
    }
  }

  Future<void> updateSelectedStockListNew(
      int index, BuildContext context) async {
    try {
      if (await getHistoricalData(tickerList[index].ticker, context)) {
        await SearchRestApiService()
            .addStockToSelectedStockList(AddStocksToSelectedStockListRequest(
          tickerId: tickerList[index].tickerId,
        ));

        // Provider.of<StockPriceListener>(context, listen: false)
        //     .socket!
        //     .emit('tick');
        // await appBarProvider!.fetchUserAccountDetails();
        updateSelectedStock(index, true);

        selectedStockList.data!.add(SelectedTickerModel(
            ssTicker: tickerList[index].ticker,
            ssTickerId: tickerList[index].tickerId));
        isBtnClicked = false;
        print("all the await functions executed");
      }
    } on HttpApiException catch (err) {
      isBtnClicked = false;
      print(err);
    } finally {
      print("In the finally statement");
    }
  }

  Future<void> updateSelectedStockList(int index, BuildContext context) async {
    try {
      if (await getHistoricalData(tickerList[index].ticker, context)) {
        await SearchRestApiService()
            .addStockToSelectedStockList(AddStocksToSelectedStockListRequest(
          tickerId: tickerList[index].tickerId,
        ));

        // Provider.of<StockPriceListener>(context, listen: false)
        //     .socket!
        //     .emit('tick');
        // await appBarProvider!.fetchUserAccountDetails();
        updateSelectedStock(index, true);
        // await getSelectedStockList();
        // await searchingStocKByName(currentPage,
        //     query: textEditingController.text);

        selectedStockList.data!
            .add(SelectedTickerModel(ssId: tickerList[index].tickerId));
        isBtnClicked = false;
        print("all the await functions executed");
      }
    } on HttpApiException catch (err) {
      isBtnClicked = false;
      print(err);
    } finally {
      print("In the finally statement");
    }
  }

  Future<void> getSelectedStockList() async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();

      SelectedStockListResponse? value = await SearchRestApiService()
          .getSelectedStockList(SelectedStockListRequest(
        regId: pref.getInt("reg_id").toString(),
      ));
      print("the await function is executed");
      print(value);
      selectedStockList = value!;
      print(selectedStockList.data!.length);
    } on HttpApiException catch (err) {
      _isBtnClicked = false;
      print(err);
    } finally {
      print("in the finally block");
    }
  }

  // shadaab function starts

  Future<List<TickerModel>> determineSelectedAndUnselectedTickers(
      List<TickerModel> tickerList,
      List<SelectedTickerModel> selectedTickerList) async {
    print("inside determine");
    final List<TickerModel> tempTickerList = [];

    for (var i = 0; i < tickerList.length; i++) {
      bool _isSelected = false;
      if (selectedTickerList.isNotEmpty) {
        for (int j = 0; j < selectedTickerList.length; j++) {
          if (selectedTickerList[j].ssTickerId == tickerList[i].tickerId) {
            _isSelected = true;
          }
        }
      }

      // print(_isSelected);
      // print(tickerList.length);
      // print(selectedTickerList.length);
      tempTickerList.add(TickerModel(
        isSelected: _isSelected,
        tickerId: int.tryParse(tickerList[i].tickerId.toString()) ?? 0,
        tickerExchange: tickerList[i].tickerExchange ?? "",
        tickerIssuerName: tickerList[i].tickerIssuerName ?? "",
        ticker: tickerList[i].ticker ?? "",
      ));
    }
    return tempTickerList;
  }

  // shadaab function end

  Future<void> searchingStockByNameNew(int pageNumber,
      {String query = "", String sectorName = ""}) async {
    print("inside searchingStockByNameNew");
    isLoading = true;
    try {
      final res = await SearchRestApiService().getSearchingStocksByName(
          GetSearchingStocksByNameRequest(
              pageNumber: pageNumber,
              stockName: query,
              sectorName: sectorName));

      tickerList = await determineSelectedAndUnselectedTickers(
          res!.data!, selectedStockList.data ?? []);

      print(tickerList.length);

      isLoading = false;
    } on HttpApiException catch (err) {
      print(err);
      isLoading = false;
    } finally {
      print("In the finally block");
    }
  }

  Future<void> searchingStocKByName(int pageNumber, {String query = ""}) async {
    try {
      final res = await SearchRestApiService().getSearchingStocksByName(
          GetSearchingStocksByNameRequest(
              pageNumber: pageNumber, stockName: query, sectorName: ""));
      final List<TickerModel> searchByName = [];
      for (var i = 0; i < res!.data!.length; i++) {
        bool _isSelected = false;
        if (selectedStockList.data!.isNotEmpty) {
          for (int j = 0; j < selectedStockList.data!.length; j++) {
            if (selectedStockList.data![j].ssTickerId ==
                res.data![i].tickerId) {
              _isSelected = true;
            }
          }
        }
        searchByName.add(TickerModel(
          isSelected: _isSelected,
          tickerId: int.tryParse(res.data![i].tickerId.toString()) ?? 0,
          tickerExchange: res.data![i].tickerExchange ?? "",
          tickerIssuerName: res.data![i].tickerIssuerName ?? "",
          ticker: res.data![i].ticker ?? "",
        ));

        updateSectorList(searchByName);
      }
    } on HttpApiException catch (err) {
      print(err);
    } finally {
      print("In the finally block");
    }
  }

  Future<void> deleteStockDraftList(
      int tickerId, String ticker, int index, BuildContext context) async {
    try {
      final pref = await SharedPreferences.getInstance();
      DeleteStockFromSelectedStockListResponse? value =
          await SearchRestApiService().deleteStockFromSelectedStockList(
              DeleteStockFromSelectedStockListRequest(
        regId: pref.getInt("reg_id").toString(),
        ticker: tickerList[index].tickerId,
        forceDelete: false,
      ));
      await getSelectedStockList();
      await searchingStocKByName(currentPage,
          query: textEditingController.text);

      if (value!.status!) {
        // await appBarProvider!.fetchUserAccountDetails();
        print("all function awaitting is executed");
        updateSelectedStock(index, false);
      } else {
        showDialog(
            context: context,
            builder: (context) {
              return SelectedStockWarningDialog(
                  warningMessage: value.message!,
                  ladderName: [], // value.data?.ladders,
                  stockName: ticker,
                  isForWarning: true, //value.data?.anyLadderActive,
                  tickerId: tickerId);
            });
      }
    } on HttpApiException catch (err) {
      if (err.runtimeType == HttpApiException &&
          err.errorCode == 400 &&
          err.errorTitle ==
              "Funds are allocated to the ladders associated with the requested stock.") {
      } else {
        print(err);
      }
    } finally {
      print("in the finally block");
    }
  }

  Future<void> removeSelectedStockNew(int tickerId, String ticker,
      BuildContext context, SelectedTickerModel selectedTicker) async {
    print("in removeSelectedStockNew");
    try {
      final pref = await SharedPreferences.getInstance();
      DeleteStockFromSelectedStockListResponse? value =
          await SearchRestApiService().deleteStockFromSelectedStockList(
              DeleteStockFromSelectedStockListRequest(
        regId: pref.getInt("reg_id").toString(),
        ticker: tickerId,
        forceDelete: false,
      ));
      print("await functions is successfully executed");

      if (value!.status!) {
        selectedStockList.data!.remove(selectedTicker);
        tickerList = await determineSelectedAndUnselectedTickers(
            tickerList, selectedStockList.data ?? []);
      } else {
        showDialog(
            context: context,
            builder: (context) {
              return SelectedStockWarningDialog(
                  warningMessage: value.message!,
                  ladderName: [], //value.data?.ladders,
                  stockName: ticker,
                  isForWarning: true,
                  tickerId: tickerId);
            });
      }
    } on HttpApiException catch (err) {
      _isBtnClicked = false;
      print(err);
    } finally {
      print("finally block of code");
    }
  }

  Future<void> removeSelectedStock(
      int tickerId, String ticker, BuildContext context) async {
    try {
      final pref = await SharedPreferences.getInstance();
      DeleteStockFromSelectedStockListResponse? value =
          await SearchRestApiService().deleteStockFromSelectedStockList(
              DeleteStockFromSelectedStockListRequest(
        regId: pref.getInt("reg_id").toString(),
        ticker: tickerId,
      ));
      print("await functions is successfully executed");

      if (value!.status!) {
        await getSelectedStockList();
        await searchingStocKByName(currentPage,
            query: textEditingController.text);
        // appBarProvider!.fetchUserAccountDetails();
      } else {
        showDialog(
            context: context,
            builder: (context) {
              return SelectedStockWarningDialog(
                  warningMessage: value.message!,
                  ladderName: [], //value.data?.ladders,
                  stockName: ticker,
                  isForWarning: true,
                  tickerId: tickerId);
            });
      }
    } on HttpApiException catch (err) {
      _isBtnClicked = false;
      print(err);
    } finally {
      print("finally block of code");
    }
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

  Future<void> bseStockNameList(int pageNumber, String selectedSector) async {
    try {
      GetSearchingStocksByNameResponse? res = await SearchRestApiService()
          .getBseStockNameBySector(GetBseStockNameBySectorRequest(
        stockName: "",
        sector: selectedSector,
        pageNumber: pageNumber,
      ));

      print("the await function is executed");
      final List<TickerModel> tickerbolListTemp = [];
      for (var i = 0; i < res!.data!.length; i++) {
        bool _isSelected = false;
        if (_selectedStockList!.data!.isNotEmpty) {
          for (int j = 0; j < _selectedStockList.data!.length; j++) {
            if (_selectedStockList.data![j].ssTickerId ==
                res.data![i].tickerId) {
              _isSelected = true;
            }
          }
        }
        tickerbolListTemp.add(
          TickerModel(
            tickerExchange: res.data![i].tickerExchange!,
            ticker: res.data![i].ticker,
            tickerId: res.data![i].tickerId,
            isSelected: _isSelected,
          ),
        );
      }
      updateSectorList(tickerbolListTemp);
    } on HttpApiException catch (err) {
      print(err);
    } finally {
      print("In the finally block");
    }
  }

  Future<void> getTickerList(int pageNumber, String selectedSector) async {
    try {
      getSelectedStockList();
      final res =
          await SearchRestApiService().getStockNameList(GetStockNameListRequest(
        sector: selectedSector,
        pageNumber: pageNumber,
      ));
      print("got the awaitted res");

      final List<TickerModel> tickerbolListTemp = [];
      for (var i = 0; i < res!.length; i++) {
        bool _isSelected = false;
        if (selectedStockList.data!.isNotEmpty) {
          for (int j = 0; j < selectedStockList.data!.length; j++) {
            if (selectedStockList.data![j].ssTickerId == res[i].tickerId) {
              _isSelected = true;
            }
          }
        }
        tickerbolListTemp.add(
          TickerModel(
            tickerExchange: res[i].tickerExchange!,
            ticker: res[i].ticker!,
            tickerId: res[i].tickerId!,
            isSelected: _isSelected,
          ),
        );
      }
      updateSectorList(tickerbolListTemp);
    } on HttpApiException catch (err) {
      print(err);
    } finally {
      print("in the finally block");
    }
  }
}
