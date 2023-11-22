import 'package:dozen_diamond/components/helper.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Provider/api_data_provider.dart';
import '../../Provider/dataProvider.dart';
import '../../Provider/socketProvider.dart';
import '../../core/custom_colors_light.dart';
import '../../models/api_models/add_user_stocks_draft_request.dart';
import '../../models/api_models/delete_user_stocks_draft_request.dart';
import '../../models/api_models/get_searching_stocks_by_name_request.dart';
import '../../models/api_models/get_stock_name_list_request.dart';
import '../../models/api_models/get_user_stock_draft_request.dart';
import '../../models/api_models/get_user_stock_draft_response.dart';
import '../../models/sector_stock_selected_model.dart';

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
  int currentPage = 0;
  bool isLoading = false;
  SocketProvider? _socketProvider;
  SocketProvider? _socketProviderWithoutListener;
  final textEditingController = TextEditingController();
  List<GetUserStockDraftResponse> _selectedStockList = [];
  DataProvider? _dataProvider;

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
    getSelectedStockList();
    searchingStocKByName(currentPage);
  }

  void _updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  Future<void> updateSelectedStockList(int index) async {
    try {
      setState(() {
        isLoading = true;
      });
      final pref = await SharedPreferences.getInstance();
      await ApiDataProvider()
          .addUserStocksDraftList(AddUserStocksDraftRequest(
        regId: pref.getInt("reg_id").toString(),
        stockList: [
          _socketProvider!.bankingSectorStockSelectedList[index].symId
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
          _socketProviderWithoutListener!.updateSelectedStock(index, true);
        }
      });
      setState(() {
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      showCustomAlertDialogFromHelper(context, e.toString());
    }
  }

  Future<void> getSelectedStockList() async {
    SharedPreferences.getInstance().then((pref) {
      ApiDataProvider()
          .getUserStocksDraftList(GetUserStockDraftRequest(
        regId: pref.getInt("reg_id").toString(),
      ))
          .then((value) {
        _selectedStockList = value!;
        _updateState();
      });
    });
  }

  Future<bool> _deleteStockDraftList(int index) async {
    // List<int> stockIdList = [];
    bool deleteStock = false;
    setState(() {
      isLoading = true;
    });

    final pref = await SharedPreferences.getInstance();
    await ApiDataProvider()
        .deleteUserStocksDraftList(DeleteUserStocksDraftRequest(
      regId: pref.getInt("reg_id").toString(),
      stockList: [_socketProvider!.bankingSectorStockSelectedList[index].symId],
    ))
        .then((value) {
      if (!value!.error!) {
        getSelectedStockList();
        deleteStock = true;
      } else {
        Fluttertoast.showToast(msg: value.message!);
      }
    });
    setState(() {
      isLoading = false;
    });
    return deleteStock;
  }

  Future<void> searchingStocKByName(int pageNumber, {String query = ""}) async {
    try {
      setState(() {
        isLoading = true;
      });
      final res = await ApiDataProvider().getSearchingStocksByName(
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
          print("resttest${res.data?[i].symExchange}");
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
        _socketProviderWithoutListener?.initSocket();
        Future.delayed(const Duration(microseconds: 300)).then(
          (value) {
            _socketProviderWithoutListener?.emitStock();
          },
        );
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

  Future<void> _removeSelectedStock(int symId) async {
    final pref = await SharedPreferences.getInstance();
    await ApiDataProvider()
        .deleteUserStocksDraftList(DeleteUserStocksDraftRequest(
          regId: pref.getInt("reg_id").toString(),
          stockList: [symId],
        ))
        .then((value) => {getSelectedStockList()});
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
                      _socketProvider!.bankingSectorStockSelectedList;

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
    print("called");
    return WillPopScope(
      onWillPop: () async {
        print("jetray1: ");
        if (widget.refreshProviderState == true) {
          print("jetray");
          await getStockList(currentPage);
        }
        Navigator.of(context).pop();
        return true;
      },
      child: Scaffold(
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        resizeToAvoidBottomInset: false,
        backgroundColor: const Color(0xFF15181F),
        appBar: AppBar(
          elevation: 0,
          backgroundColor: const Color(0xFF15181F),
          centerTitle: true,
          title: const Text("Search Stocks"),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
            onPressed: () {
              Navigator.of(context).pop(true);
            },
          ),
        ),
        body: Column(
          children: [
            Container(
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
                  decoration: const InputDecoration(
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
                    hintStyle: TextStyle(color: Colors.white),
                    contentPadding: EdgeInsets.symmetric(vertical: 10),
                    border: InputBorder.none,
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(5.0),
                      child: Icon(
                        Icons.search,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  style: kBodyText,
                ),
              ),
              // IconButton(
              //   onPressed: () {
              //     showSearch(
              //         context: context,
              //         delegate: CustomSearchDelegate());
              //   },
              //   icon: const Icon(
              //     Icons.search,
              //     color: Colors.white,
              //   ),
              // ),
            ),
            Expanded(
              child: _socketProvider!.bankingSectorStockSelectedList.isEmpty
                  ? Container(
                      margin: EdgeInsets.only(
                          top: MediaQuery.of(context).size.height * 0.25),
                      child: Text(
                        "Does not match any result",
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsets.all(20),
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
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 5),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              color: index % 2 == 0
                                                  ? Colors.green
                                                  : Colors.green,
                                            ),
                                            child: Text(
                                              _socketProvider!
                                                  .bankingSectorStockSelectedList[
                                                      index]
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
                                                      .bankingSectorStockSelectedList[
                                                          index]
                                                      .symSecurityId,
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 18,
                                                  ),
                                                ),
                                                const SizedBox(height: 5),
                                                Text(
                                                  _socketProvider!
                                                      .bankingSectorStockSelectedList[
                                                          index]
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
                                                .bankingSectorStockSelectedList[
                                                    index]
                                                .isSelected
                                            ? IconButton(
                                                onPressed: () async {
                                                  if (await _deleteStockDraftList(
                                                      index)) {
                                                    _socketProviderWithoutListener!
                                                        .updateSelectedStock(
                                                            index, false);
                                                  }
                                                },
                                                icon: Icon(
                                                  Icons.remove_circle_outline,
                                                  color: Colors.red,
                                                ),
                                              )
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
                              itemCount: _socketProvider!
                                  .bankingSectorStockSelectedList.length,
                              separatorBuilder: (context, index) =>
                                  const Divider(
                                color: Colors.white24,
                              ),
                            ),
                    ),
            ),
            // if (_selectedStockList.isNotEmpty) ...[
            //   Row(
            //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //     children: [
            //       Container(
            //         margin: EdgeInsets.only(left: 20, top: 10),
            //         alignment: Alignment.centerLeft,
            //         child: Text(
            //           'Selected stocks',
            //           style: TextStyle(color: Colors.cyan, fontSize: 17),
            //         ),
            //       ),
            //       Container(
            //         margin: EdgeInsets.only(right: 20, top: 10),
            //         alignment: Alignment.centerLeft,
            //         child: ElevatedButton(
            //             onPressed: () async {
            //               var paneer = await Navigator.push(
            //                   context,
            //                   MaterialPageRoute(
            //                       builder: ((context) =>
            //                           SelectedStocksPage(updateIndex: () {}))));
            //               // Navigator.of(context).pop(paneer);
            //               Navigator.of(context).pop(true);
            //             },
            //             style: ElevatedButton.styleFrom(
            //                 backgroundColor: Colors.cyan,
            //                 padding: EdgeInsets.zero),
            //             child: Text('Next',
            //                 style:
            //                     TextStyle(color: Colors.white, fontSize: 17))),
            //       ),
            //     ],
            //   ),
            //   SizedBox(
            //     height: 5,
            //   ),
            //   Container(
            //     constraints: BoxConstraints(maxHeight: 90),
            //     width: MediaQuery.of(context).size.width * 0.9,
            //     child: SingleChildScrollView(
            //       padding: EdgeInsets.zero,
            //       scrollDirection: Axis.vertical,
            //       child: Wrap(children: _selectedStockTag()),
            //     ),
            //   )
            // ],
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
                            currentPage -= 1;
                            await _socketProviderWithoutListener
                                ?.unsubscribeStock();
                            searchingStocKByName(currentPage,
                                query: textEditingController.text);
                            print("redrocky:$currentPage");
                          }
                        },
                      ),
                    )
                  else
                    const SizedBox(),
                  if (_socketProvider!.bankingSectorStockSelectedList.length >=
                      10)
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
                          await _socketProviderWithoutListener
                              ?.unsubscribeStock();
                          searchingStocKByName(currentPage,
                              query: textEditingController.text);
                          print("redrock:$currentPage");
                        },
                      ),
                    )
                  else
                    const SizedBox()
                ],
              ),
          ],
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
      ),
    );
  }
}
