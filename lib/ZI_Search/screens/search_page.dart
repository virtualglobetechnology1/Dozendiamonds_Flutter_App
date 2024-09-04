import 'package:dozen_diamond/ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import 'package:dozen_diamond/global/functions/screenWidthRecoginzer.dart';

import '../../ZI_search/screens/stock_by_sector_page.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../ZI_search/models/add_sector_wise_stock_list.dart';
import '../../global/constants/custom_colors_light.dart';
import '../../global/functions/debouncer.dart';
import '../../global/models/http_api_exception.dart';
import '../../global/services/stock_price_listener.dart';
import '../../global/widgets/selected_stock_warning_dialog.dart';
import '../models/delete_user_stocks_draft_response.dart';
import '../models/get_searching_stocks_by_name_request.dart';
import '../models/get_sector_wise_stock_list_response.dart';
import '../models/selected_stock_list_request.dart';
import '../models/selected_stock_list_respone.dart';
import '../../ZI_search/models/sector_stock_selected_model.dart';
import '../models/add_stocks_to_selected_stock_list_request.dart';
import '../models/delete_user_stocks_draft_request.dart';
import '../services/search_rest_api_service.dart';
import '../stateManagement/search_provider.dart';
import '../widgets/stock_add_query_dialog.dart';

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
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  late SearchProvider searchProvider;

  void _triggerDrawer() {
    _key.currentState!.openDrawer();
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      searchProvider = Provider.of<SearchProvider>(context, listen: false);
      searchProvider.getSelectedStockList().then((value) {
        searchProvider.searchingStocKByName(searchProvider.currentPage);
      });

      searchProvider.sectorWiseStock(widget.updateIndex);
      Future.delayed(Duration.zero).then((value) async {
        await showDialog(
            context: context,
            builder: (ctx) => filterDialogbox(),
            barrierDismissible: false);
      });
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  // void _updateState() {
  //   if (mounted) {
  //     setState(() {});
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    double screenWidth = screenWidthRecognizer(context);
    searchProvider = Provider.of<SearchProvider>(context, listen: true);
    return Scaffold(
      key: _key,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      resizeToAvoidBottomInset: false,
      // drawer: const NavigationDrawerWidget(),
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: Container(
                width: screenWidth,
                child: Column(
                  children: [
                    SizedBox(
                      height: AppBar().preferredSize.height * 1.2,
                    ),
                    Row(
                      children: [
                        searchBar(),
                        stockFilterDialogBoxBtn(),
                      ],
                    ),
                    searchedStockListing(),
                    if (!searchProvider.isLoading)
                      searchedStockPaginationBtns(),
                    if (searchProvider.selectedStockList.data!.isNotEmpty)
                      ...selectedStockListing(),
                  ],
                ),
              ),
            ),
            CustomHomeAppBarWithProvider(
              backButton: false,
              leadingAction:
                  _triggerDrawer, //these leadingAction button is not working, I have tired making it work, but it isn't.
            ),
          ],
        ),
      ),
    );
  }

  Widget filterDialogbox() {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        padding: const EdgeInsets.only(bottom: 5),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(
              0xFF15181F), //value.defaultTheme ? Colors.white : Color(0xFF15181F),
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
              children: searchProvider.filterList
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
                              color: false // value.defaultTheme
                                  ? Colors.black
                                  : Colors.white,
                            ),
                            title: Text(
                              e,
                              style: TextStyle(
                                  color: false // value.defaultTheme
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
                                        msg: 'This feature will unlock soon!');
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
  }

  Widget sectorListDialogBox() {
    return StatefulBuilder(
      builder: (context, _localState) {
        if (searchProvider.sectorWiseStockList.isEmpty) {
          searchProvider.sectorWiseStock(widget.updateIndex).then((value) {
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
                  child: searchProvider.sectorWiseStockList.isEmpty
                      ? Center(
                          child:
                              const Text("N/A", style: TextStyle(fontSize: 20)))
                      : ClipRRect(
                          borderRadius: BorderRadius.vertical(
                              bottom: Radius.circular(20)),
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: searchProvider.sectorWiseStockList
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
                                                    searchProvider.currentPage =
                                                        0;
                                                    searchProvider.isLoading =
                                                        true;
                                                    return e.route;
                                                  },
                                                ),
                                              );
                                              searchProvider
                                                  .getSelectedStockList()
                                                  .then((value) {
                                                searchProvider
                                                    .searchingStocKByName(
                                                        searchProvider
                                                            .currentPage);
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

  List<Widget> _selectedStockTag() {
    return searchProvider.selectedStockList.data!.map((selectedStock) {
      return Container(
        margin: EdgeInsets.symmetric(vertical: 3, horizontal: 3),
        padding: EdgeInsets.only(
          right: 5,
          left: 5,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(7),
          border: Border.all(
              color: false // value.defaultTheme
                  ? Colors.black
                  : Colors.white),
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
                      searchProvider.stockList;

                  for (int i = 0; i < stockList.length; i++) {
                    if (stockList[i].symId == selectedStock.symId) {
                      _stockInListExist = true;
                      indexIfExist = i;
                    }
                  }
                  if (_stockInListExist) {
                    await searchProvider.deleteStockDraftList(
                        selectedStock.symId!,
                        selectedStock.symSecurityId!,
                        indexIfExist!);
                  } else {
                    searchProvider.removeSelectedStock(selectedStock.symId!,
                        selectedStock.symSecurityId!, context);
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
          if (searchProvider.currentPage > 0)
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
                  if (searchProvider.currentPage > 0) {
                    searchProvider.isLoading = true;

                    searchProvider.currentPage -= 1;

                    searchProvider.searchingStocKByName(
                        searchProvider.currentPage,
                        query: searchProvider.textEditingController.text);
                  }
                },
              ),
            )
          else
            const SizedBox(),
          if (searchProvider.stockList.length >= 50)
            Container(
              margin: const EdgeInsets.only(right: 40, bottom: 0),
              child: InkWell(
                child: const Icon(
                  Icons.keyboard_double_arrow_right_outlined,
                  color: Colors.blue,
                  size: 40,
                ),
                onTap: () async {
                  searchProvider.isLoading = true;
                  searchProvider.currentPage += 1;

                  searchProvider.searchingStocKByName(
                      searchProvider.currentPage,
                      query: searchProvider.textEditingController.text);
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
              searchProvider.debouncer.run(() {
                searchProvider.currentPage = 0;
                searchProvider.searchingStocKByName(searchProvider.currentPage,
                    query: searchProvider.textEditingController.text);
              });
            },
            focusNode: searchProvider.searchBarFocus,
            textInputAction: TextInputAction.search,
            controller: searchProvider.textEditingController,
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
                  color: false // _themeProvider!.defaultTheme
                      ? Colors.black54
                      : Colors.white),
              contentPadding: EdgeInsets.symmetric(vertical: 10),
              border: InputBorder.none,
              prefixIcon: Padding(
                padding: EdgeInsets.all(5.0),
                child: Icon(
                  Icons.search,
                  color: false // _themeProvider!.defaultTheme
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

  Widget stockFilterDialogBoxBtn() {
    return InkWell(
      onTap: () async {
        await showDialog(
            context: context,
            builder: (ctx) => filterDialogbox(),
            barrierDismissible: false);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              height: 22,
              width: 22,
              color: false // _themeProvider!.defaultTheme
                  ? Colors.black
                  : Colors.white,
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
      child: searchProvider.stockList.isEmpty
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
              child: searchProvider.isLoading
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
                                      searchProvider
                                          .stockList[index].symExchange,
                                      style: const TextStyle(
                                          color:
                                              Color.fromARGB(255, 20, 24, 228)),
                                    ),
                                  ),
                                  const SizedBox(width: 20),
                                  Text(
                                    searchProvider
                                        .stockList[index].symSecurityId,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      searchProvider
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
                                child: searchProvider
                                        .stockList[index].isSelected
                                    ? SizedBox(height: 45)
                                    : IconButton(
                                        onPressed: () async {
                                          if (searchProvider.isBtnClicked) {
                                            searchProvider.isBtnClicked = true;
                                            await searchProvider
                                                .updateSelectedStockList(
                                                    index, context);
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
                      itemCount: searchProvider.stockList.length,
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
          Container(
            margin: EdgeInsets.only(left: 7, top: 10),
            alignment: Alignment.centerLeft,
            child: Text(
              'Selected stocks',
              style: TextStyle(
                  color: false // value.defaultTheme
                      ? Colors.blue
                      : Color(0xFF0099CC),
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
            maxHeight: MediaQuery.of(context).size.height * 0.11),
        width: MediaQuery.of(context).size.width * 0.97,
        child: RawScrollbar(
          thumbColor: Colors.blue,
          controller: searchProvider.selectedStockScrollController,
          radius: Radius.circular(10),
          thumbVisibility: true,
          child: SingleChildScrollView(
            controller: searchProvider.selectedStockScrollController,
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
                  if (!searchProvider.isBtnClicked) {
                    searchProvider.isBtnClicked = true;
                    searchProvider.searchBarFocus.unfocus();
                    searchProvider.textEditingController.clear();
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
}
