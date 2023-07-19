import 'package:dozen_diamond/Provider/api_data_provider.dart';
import 'package:dozen_diamond/Provider/dataProvider.dart';
import 'package:dozen_diamond/screens/new_screens/search_page.dart';
import 'package:dozen_diamond/widgets/filter_dialog_box.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Provider/socketProvider.dart';
import '../../components/helper.dart';
import '../../constants/constants.dart';
import '../../models/api_models/add_user_stocks_draft_request.dart';
import '../../models/api_models/delete_user_stocks_draft_request.dart';
import '../../models/api_models/get_stock_name_list_request.dart';
import '../../models/sector_stock_selected_model.dart';
import '../../widgets/autowithdrawdialog2.dart';
import '../../widgets/custom_home_app_bar.dart';
import '../../widgets/nav_drawer.dart';

class CreatePortfolioPage extends StatefulWidget {
  final Function updateIndex;
  final bool displayFilterDialog;
  const CreatePortfolioPage(
      {super.key, required this.updateIndex, this.displayFilterDialog = true});

  @override
  State<CreatePortfolioPage> createState() => _CreatePortfolioPageState();
}

class _CreatePortfolioPageState extends State<CreatePortfolioPage> {
  DataProvider? _dataProvider;
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  bool isLoading = true;
  int currentPage = 1;
  List<int> stockIdList = [];
  var totalSelectedStock = 0;
  final textEditingController = TextEditingController();

  SocketProvider? _socketProvider;
  SocketProvider? _socketProviderWithoutListener;

  // SocketProvider _socketProvider({bool listen = true}) {
  //   return Provider.of<SocketProvider>(context, listen: listen);
  // }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_dataProvider == null) {
      _dataProvider ??= Provider.of<DataProvider>(context);
      //
      _socketProvider ??= Provider.of<SocketProvider>(context);
      _socketProviderWithoutListener ??=
          Provider.of<SocketProvider>(context, listen: false);
      //
      setState(() {
        getStockList(currentPage);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.displayFilterDialog) {
      Future.delayed(Duration.zero).then((value) async {
        var bluewhale = await showDialog(
          context: context,
          builder: (ctx) => FilterDialogBox(
            updateIndex: widget.updateIndex,
            activityContext: ctx,
          ),
        );
        if (bluewhale == "sheikh") {
          widget.updateIndex(1);
        }
        print("bluewhale$bluewhale");
      });
    }
    // getStockList(currentPage);
  }

  @override
  void dispose() {
    _socketProviderWithoutListener?.unsubscribeStock();
    // _socketProvider(listen: false).unsubscribeStock();
    super.dispose();
  }

  Future<void> _deleteStockDraftList(int index) async {
    // List<int> stockIdList = [];
    setState(() {
      isLoading = true;
    });

    final pref = await SharedPreferences.getInstance();
    await ApiDataProvider()
        .deleteUserStocksDraftList(DeleteUserStocksDraftRequest(
      regId: pref.getInt("reg_id").toString(),
      stockList: [_socketProvider!.bankingSectorStockSelectedList[index].symId],
    ));
    setState(() {
      isLoading = false;
    });
  }

  void getStockList(int pageNunmber) {
    setState(() {
      isLoading = true;
    });
    ApiDataProvider()
        .getStockNameList(GetStockNameListRequest(
      sector: "",
      pageNumber: pageNunmber,
    ))
        .then((res) {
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
        // _socketProvider(listen: false).updateSectorList(stockListTemp);
        // _socketProvider(listen: false).initSocket();
        _socketProvider?.updateSectorList(stockListTemp);
        _socketProvider?.initSocket();
        Future.delayed(const Duration(milliseconds: 300)).then((value) {
          // _socketProvider(listen: false).emitStock();
          _socketProvider?.emitStock();
        });
      } catch (e) {
        print(e.toString());
      }
    });
  }

  void _triggerDrawer() {
    print("object786");
    _key.currentState!.openDrawer();
  }

  Future<void> updateSelectedStockList(int index) async {
    // for (var i = 0;
    //     i < _socketProvider!.bankingSectorStockSelectedList.length;
    //     i++) {
    //   if (_socketProvider!.bankingSectorStockSelectedList[i].isSelected) {
    //     stockIdList
    //         .add(_socketProvider!.bankingSectorStockSelectedList[i].symId);
    //   }
    // }
    progressbar(context);
    final pref = await SharedPreferences.getInstance();
    final res = await ApiDataProvider()
        .addUserStocksDraftList(AddUserStocksDraftRequest(
      regId: pref.getInt("reg_id").toString(),
      stockList: [_socketProvider!.bankingSectorStockSelectedList[index].symId],
    ));
    Navigator.of(context).pop("saquib");
    if (res?.error == true) {
      // print("alksjdfbgakdsj;bf : ${}")
      showCustomAlertDialogFromHelper(context, res?.message ?? "");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _key,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      resizeToAvoidBottomInset: false,
      drawer: NavigationDrawerWidget(updateIndex: widget.updateIndex),
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 60.0),
              child: ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  begin: const Alignment(0, 0.8),
                  end: Alignment.bottomCenter,
                  colors: [
                    kBackgroundColor,
                    kBackgroundColor.withOpacity(0),
                  ],
                ).createShader(bounds),
                blendMode: BlendMode.dstATop,
                child: Column(
                  children: [
                    // const SizedBox(
                    //   height: 10,
                    // ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (ctx) => const AutoWithdrawDialog2(),
                              );
                            },
                            child: Container(
                              margin: const EdgeInsets.fromLTRB(20, 10, 10, 10),
                              child: const Text(
                                'Select Stocks',
                                textAlign: TextAlign.left,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                ),
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () async {
                              var bluewhale = await showDialog(
                                context: context,
                                builder: (ctx) => FilterDialogBox(
                                    activityContext: ctx,
                                    updateIndex: widget.updateIndex),
                              );
                              if (bluewhale == "sheikh") {
                                widget.updateIndex(1);
                              }
                              print("bluewhale$bluewhale");
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20.0, vertical: 10),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Image.asset(
                                    "lib/assets/icons/filter.png",
                                    color: Colors.white,
                                    height: 22,
                                    width: 22,
                                  ),
                                  const SizedBox(
                                    width: 5,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        InkWell(
                          onTap: () async {
                            final res = await Navigator.of(context)
                                .push(MaterialPageRoute(
                              builder: (context) {
                                return SearchPage(
                                  refreshProviderState: true,
                                  updateIndex: widget.updateIndex,
                                );
                              },
                            ));
                            if (res == true) {
                              getStockList(currentPage);
                            }
                          },
                          child: Container(
                              margin: const EdgeInsets.only(
                                  left: 30, top: 10, bottom: 5),
                              child: const Icon(Icons.search,
                                  size: 30, color: Colors.white)),
                        ),
                      ],
                    ),
                    // Container(
                    //   margin: const EdgeInsets.symmetric(horizontal: 20),
                    //   alignment: Alignment.topLeft,
                    //   child: Container(
                    //     decoration: BoxDecoration(
                    //       color: Colors.transparent.withOpacity(0.2),
                    //       borderRadius: BorderRadius.circular(16),
                    //     ),
                    //     child:
                    //      TextField(
                    //       onChanged: (value) {
                    //         if (value.isNotEmpty)
                    //           Navigator.of(context).push(MaterialPageRoute(
                    //             builder: (context) {
                    //               return SearchPage(
                    //                 query: value,
                    //                 updateIndex: widget.updateIndex,
                    //               );
                    //             },
                    //           ));
                    //       },
                    //       textInputAction: TextInputAction.search,
                    //       controller: textEditingController,
                    //       decoration: const InputDecoration(
                    //         enabledBorder: OutlineInputBorder(
                    //           borderSide: BorderSide(
                    //             width: 1,
                    //             color: Colors.white,
                    //           ),
                    //         ),
                    //         focusedBorder: OutlineInputBorder(
                    //           borderSide: BorderSide(
                    //             width: 0.7,
                    //             color: Colors.white,
                    //           ),
                    //         ),
                    //         hintText: 'Search Stocks',
                    //         hintStyle: TextStyle(color: Colors.white),
                    //         contentPadding: EdgeInsets.symmetric(vertical: 10),
                    //         border: InputBorder.none,
                    //         prefixIcon: Padding(
                    //           padding: EdgeInsets.all(5.0),
                    //           child: Icon(
                    //             Icons.search,
                    //             color: Colors.white,
                    //           ),
                    //         ),
                    //       ),
                    //       style: kBodyText,
                    //     ),
                    //   ),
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
                    const SizedBox(
                      height: 5,
                    ),
                    _socketProvider!.bankingSectorStockSelectedList.isEmpty
                        ? Container(
                            margin: EdgeInsets.only(
                                top: MediaQuery.of(context).size.height * 0.25),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Center(
                                  child: Text("No Data Available"),
                                ),
                              ],
                            ),
                          )
                        : Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: isLoading
                                  ? const Center(
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                      ),
                                    )
                                  : ListView.separated(
                                      itemBuilder: (context, index) {
                                        final pV = double.tryParse(
                                            _socketProvider!
                                                .bankingSectorStockSelectedList[
                                                    index]
                                                .percentVariation);
                                        return Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Row(
                                                children: [
                                                  Container(
                                                    padding: const EdgeInsets
                                                            .symmetric(
                                                        horizontal: 10,
                                                        vertical: 5),
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(20),
                                                        color: index % 2 == 0
                                                            ? Colors.green
                                                            : Colors.green),
                                                    child: Text(
                                                      _socketProvider!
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
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          _socketProvider!
                                                              .bankingSectorStockSelectedList[
                                                                  index]
                                                              .symSecurityId,
                                                          style:
                                                              const TextStyle(
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontSize: 18,
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                          height: 5,
                                                        ),
                                                        Text(_socketProvider!
                                                            .bankingSectorStockSelectedList[
                                                                index]
                                                            .stockName),
                                                        Text(
                                                          " (${_socketProvider!.bankingSectorStockSelectedList[index].percentVariation}%)",
                                                          style: TextStyle(
                                                            fontSize: 14,
                                                            color: pV != null
                                                                ? pV < 0
                                                                    ? Colors.red
                                                                    : pV == 0
                                                                        ? Colors
                                                                            .white
                                                                        : Colors
                                                                            .green
                                                                : Colors
                                                                    .transparent,
                                                          ),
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
                                                          _socketProviderWithoutListener!
                                                              .updateSelectedStock(
                                                                  index, false);
                                                          await _deleteStockDraftList(
                                                              index);
                                                        },
                                                        icon: Icon(
                                                          Icons
                                                              .remove_circle_outline,
                                                          color: Colors.red,
                                                        ),
                                                      )
                                                    : IconButton(
                                                        onPressed: () async {
                                                          _socketProviderWithoutListener!
                                                              .updateSelectedStock(
                                                                  index, true);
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
                                          .bankingSectorStockSelectedList
                                          .length,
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
                          if (currentPage > 1)
                            Container(
                              margin:
                                  const EdgeInsets.only(left: 40, bottom: 0),
                              child: InkWell(
                                child: const Icon(
                                  Icons.keyboard_double_arrow_left_outlined,
                                  textDirection: TextDirection.rtl,
                                  color: Colors.blue,
                                  size: 40,
                                ),
                                onTap: () async {
                                  if (currentPage > 1) {
                                    currentPage -= 1;
                                    getStockList(currentPage);
                                  }
                                },
                              ),
                            )
                          else
                            const SizedBox(),
                          if (_socketProvider!
                                  .bankingSectorStockSelectedList.length >=
                              10)
                            Container(
                              margin:
                                  const EdgeInsets.only(right: 40, bottom: 0),
                              child: InkWell(
                                child: const Icon(
                                  Icons.keyboard_double_arrow_right_outlined,
                                  color: Colors.blue,
                                  size: 40,
                                ),
                                onTap: () async {
                                  currentPage += 1;
                                  getStockList(currentPage);
                                },
                              ),
                            )
                          else
                            const SizedBox()
                        ],
                      )
                  ],
                ),
              ),
            ),
            CustomHomePageAppBar(
              leadingAction: _triggerDrawer,
            ),
          ],
        ),
      ),
      // floatingActionButton: check!.isNotEmpty
      //     ? FloatingActionButton.extended(
      //         backgroundColor: const Color(0xff2596be),
      //         elevation: 20,
      //         onPressed: () async {
      //           widget.updateIndex(1);
      //         },
      //         label: const Text("Continue"),
      //       )
      //     : const SizedBox(),
    );
  }
}
