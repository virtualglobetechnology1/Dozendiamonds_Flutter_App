import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../ZI_search/models/sector_stock_selected_model.dart';
import '../../global/functions/debouncer.dart';
import '../../global/models/http_api_exception.dart';
import '../../global/services/stock_price_listener.dart';
import '../../global/widgets/selected_stock_warning_dialog.dart';
import '../models/add_sector_wise_stock_list.dart';
import '../models/add_stocks_to_selected_stock_list_request.dart';
import '../models/delete_user_stocks_draft_request.dart';
import '../models/delete_user_stocks_draft_response.dart';
import '../models/get_searching_stocks_by_name_request.dart';
import '../models/get_sector_wise_stock_list_response.dart';
import '../models/selected_stock_list_request.dart';
import '../models/selected_stock_list_respone.dart';
import '../screens/stock_by_sector_page.dart';
import '../services/search_rest_api_service.dart';
import '../widgets/stock_add_query_dialog.dart';

class SearchProvider extends ChangeNotifier {
  List<SectorStockSelectedModel> _stockList = [];

  List<SectorStockSelectedModel> get stockList => _stockList;

  set stockList(List<SectorStockSelectedModel> value) {
    _stockList = value;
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

  SelectedStockListResponse _selectedStockList =
      SelectedStockListResponse(data: []);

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

  List<SectorWiseStockListModel> _sectorWiseStockList = [];

  List<SectorWiseStockListModel> get sectorWiseStockList =>
      _sectorWiseStockList;

  set sectorWiseStockList(List<SectorWiseStockListModel> value) {
    _sectorWiseStockList = value;
    notifyListeners();
  }

  void updateSectorList(List<SectorStockSelectedModel> tempList) {
    stockList = tempList;
    notifyListeners();
  }

  void updateSelectedStock(int index, bool isStockSelected) {
    stockList[index].isSelected = isStockSelected;
    notifyListeners();
  }

  void removeFromList(int index) {
    stockList.removeAt(index);
    notifyListeners();
  }

  void clearList() {
    stockList.clear();
    notifyListeners();
  }

  Future<void> sectorWiseStock(Function updateIndex) async {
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
                updateIndex: updateIndex),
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

  Future<void> updateSelectedStockList(int index, BuildContext context) async {
    try {
      if (await getHistoricalData(stockList[index].symSecurityId, context)) {
        await SearchRestApiService()
            .addStockToSelectedStockList(AddStocksToSelectedStockListRequest(
          stockList: [stockList[index].symId],
        ));

        // Provider.of<StockPriceListener>(context, listen: false)
        //     .socket!
        //     .emit('tick');
        // await appBarProvider!.fetchUserAccountDetails();
        updateSelectedStock(index, true);
        await getSelectedStockList();
        await searchingStocKByName(currentPage,
            query: textEditingController.text);
        _isBtnClicked = false;
        print("all the await functions executed");
      }
    } on HttpApiException catch (err) {
      _isBtnClicked = false;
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
      _selectedStockList = value!;
    } on HttpApiException catch (err) {
      print(err);
    } finally {
      print("in the finally block");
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

        updateSectorList(searchByName);
        // if (mounted) {
        //   setState(() {
        //     isLoading = false;
        //   });
        // }
      }
    } on HttpApiException catch (err) {
      print(err);
    } finally {
      print("In the finally block");
    }
  }

  Future<void> deleteStockDraftList(
      int symId, String symSecurityId, int index) async {
    try {
      final pref = await SharedPreferences.getInstance();
      await SearchRestApiService().deleteStockFromSelectedStockList(
          DeleteStockFromSelectedStockListRequest(stockId: symId));
      await getSelectedStockList();
      await searchingStocKByName(currentPage,
          query: textEditingController.text);
      // await appBarProvider!.fetchUserAccountDetails();
      print("all function awaitting is executed");
      updateSelectedStock(index, false);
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

  Future<void> removeSelectedStock(
      int symId, String symSecurityId, BuildContext context) async {
    try {
      DeleteStockFromSelectedStockListResponse? value =
          await SearchRestApiService().deleteStockFromSelectedStockList(
              DeleteStockFromSelectedStockListRequest(stockId: symId));
      print("await functions is successfully executed");

      if (value!.status!) {
        await getSelectedStockList();
        await searchingStocKByName(currentPage,
            query: textEditingController.text);
        // appBarProvider!.fetchUserAccountDetails();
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
      print(err);
    } finally {
      print("finally block of code");
    }
  }
}
