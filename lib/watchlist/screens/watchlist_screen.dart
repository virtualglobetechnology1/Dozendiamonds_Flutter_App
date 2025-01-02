import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../DD_Navigation/widgets/nav_drawer.dart';
import '../../Settings/stateManagement/theme_provider.dart';
import '../../ZB_accountInfoBar/stateManagement/custom_home_app_bar_provider.dart';
import '../../ZB_accountInfoBar/widgets/custom_home_app_bar_with_provider.dart';
import '../../global/constants/currency_constants.dart';
import '../../global/functions/screenWidthRecoginzer.dart';
import '../../global/services/num_formatting.dart';
import '../../global/widgets/custom_container.dart';
import '../../socket_manager/stateManagement/web_socket_service_provider.dart';
import '../models/watch_list_data_response.dart';
import '../stateManagement/watchlist_provider.dart';

class WatchlistScreen extends StatefulWidget {
  final Function updateIndex;
  final bool isAuthenticationPresent;
  const WatchlistScreen(
      {super.key,
      this.isAuthenticationPresent = false,
      required this.updateIndex});

  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen> {
  late CustomHomeAppBarProvider customHomeAppBarProvider;
  late WatchlistProvider watchlistProvider;
  late WebSocketServiceProvider webSocketServiceProvider;
  late ThemeProvider themeProvider;

  final GlobalKey<ScaffoldState> _key = GlobalKey();

  void _triggerDrawer() {
    _key.currentState!.openDrawer();
  }

  @override
  void initState() {
    super.initState();
    Provider.of<WatchlistProvider>(context, listen: false).fetchWatchList();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = screenWidthRecognizer(context);
    CurrencyConstants currencyConstantsProvider = Provider.of(context);
    customHomeAppBarProvider =
        Provider.of<CustomHomeAppBarProvider>(context, listen: true);
    customHomeAppBarProvider.getFieldVisibilityOfAccountInfoBar();
    watchlistProvider = Provider.of<WatchlistProvider>(context, listen: true);
    webSocketServiceProvider =
        Provider.of<WebSocketServiceProvider>(context, listen: true);
    themeProvider = Provider.of<ThemeProvider>(context, listen: true);
    print(
        "here is the price ${webSocketServiceProvider.lastTradedPriceResponseMap}");
    return Scaffold(
      key: _key,
      resizeToAvoidBottomInset: false,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      drawer: NavigationDrawerWidget(updateIndex: widget.updateIndex),
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: Container(
                color: (themeProvider.defaultTheme)
                    ? Color(0XFFF5F5F5)
                    : Colors.transparent,
                height: MediaQuery.of(context).size.height,
                width: screenWidth,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 60.0),
              child: SingleChildScrollView(
                child: Center(
                  child: Container(
                    color: (themeProvider.defaultTheme)
                        ? Color(0XFFF5F5F5)
                        : Colors.transparent,
                    width: screenWidth,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 10,
                        ),

                        // remove this code

                        // ListView.builder(
                        //     physics: NeverScrollableScrollPhysics(),
                        //     itemCount: webSocketServiceProvider.testWebSocketData.length,
                        //     shrinkWrap: true,
                        //     itemBuilder: (context, index) {
                        //       return Padding(
                        //         padding: const EdgeInsets.only(bottom: 10, left: 8.0, right: 8),
                        //         child: Column(
                        //           children: [
                        //
                        //             Row(
                        //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //               children: [
                        //                 Text(
                        //                     "Symbol"
                        //                 ),
                        //
                        //                 Text(
                        //                   "${webSocketServiceProvider.testWebSocketData[index].s}",
                        //                   style: TextStyle(
                        //                       color: Colors.orange
                        //                   ),
                        //                 )
                        //               ],
                        //             ),
                        //
                        //             SizedBox(
                        //               height: 5,
                        //             ),
                        //
                        //             Row(
                        //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //               children: [
                        //                 Text(
                        //                     "Last price"
                        //                 ),
                        //
                        //                 Text(
                        //                   "${currencyConstantsProvider.currency} ${webSocketServiceProvider.testWebSocketData[index].p}",
                        //                   style: TextStyle(
                        //                       color: Colors.green
                        //                   ),
                        //                 )
                        //               ],
                        //             ),
                        //
                        //             SizedBox(
                        //               height: 5,
                        //             ),
                        //
                        //             Row(
                        //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //               children: [
                        //                 Text(
                        //                     "Volume"
                        //                 ),
                        //
                        //                 Text(
                        //                   "${webSocketServiceProvider.testWebSocketData[index].v}",
                        //                   style: TextStyle(
                        //                       color: Colors.blue
                        //                   ),
                        //                 )
                        //               ],
                        //             ),
                        //
                        //             Divider(),
                        //
                        //             SizedBox(
                        //               height: 5,
                        //             ),
                        //           ],
                        //         ),
                        //       );
                        //     }),

                        // (webSocketServiceProvider.testWebSocketData.isNotEmpty)
                        //     ?:Container(),

                        // remove above code

                        (watchlistProvider.watchList.isEmpty)
                            ? Center(
                                child: Text(
                                  "No Stock to Show",
                                ),
                              )
                            : ListView.builder(
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: watchlistProvider.watchList.length,
                                shrinkWrap: true,
                                itemBuilder: (context, index) {
                                  WatchlistData stock =
                                      watchlistProvider.watchList[index];
                                  return Column(
                                    children: [
                                      Container(
                                        margin: EdgeInsets.symmetric(
                                            vertical: 0, horizontal: 4),
                                        padding: EdgeInsets.only(
                                            left: 10,
                                            right: 10,
                                            top: 6,
                                            bottom: 6),
                                        // decoration: BoxDecoration(
                                        //   color: Colors.black,
                                        //   borderRadius: BorderRadius.circular(8),
                                        //   boxShadow: [
                                        //     BoxShadow(
                                        //       color: Colors.grey.withOpacity(0.2),
                                        //       blurRadius: 6,
                                        //       spreadRadius: 1,
                                        //       offset: Offset(0, 2),
                                        //     ),
                                        //   ],
                                        // ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            // Stock Icon and Name
                                            Row(
                                              children: [
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment.end,
                                                      children: [
                                                        Text(
                                                          stock.wlTicker ?? "",
                                                          style: TextStyle(
                                                            fontSize: 20,
                                                          ),
                                                        ),
                                                        Text(
                                                            " ${stock.wlExchange ?? '-'}",
                                                            style: TextStyle(
                                                                fontSize: 14,
                                                                color:
                                                                    Colors.grey[
                                                                        600])),
                                                      ],
                                                    ),
                                                    SizedBox(
                                                      height: 4,
                                                    ),
                                                    Text(
                                                      // '${currencyConstantsProvider.currency}${stock['price'].toStringAsFixed(2)}',
                                                      '${stock.issuerName ?? ""}',
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        color: Colors.grey[600],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            // Stock Change and Remove Button
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .end,
                                                      children: [
                                                        (webSocketServiceProvider.lastTradedPriceResponseMap[(stock.wlTickerId)] == null || webSocketServiceProvider.lastTradedPriceResponseMap[(stock.wlTickerId)] == "null")
                                                            ?
                                                        // SizedBox(
                                                        //   height: 20,
                                                        //   width: 20,
                                                        //   child: CircularProgressIndicator(),
                                                        // )
                                                        Text(
                                                          "-",
                                                          style: TextStyle(
                                                              color: stock
                                                                  .isPositive!
                                                                  ? Colors.green
                                                                  : Colors.red,
                                                              // fontWeight: FontWeight.bold,
                                                              fontSize: 18),
                                                        )
                                                            :Text(
                                                          "${amountToInrFormat(context, double.tryParse(webSocketServiceProvider.lastTradedPriceResponseMap[(stock.wlTickerId)] ?? ""))}",
                                                          style: TextStyle(
                                                              color: stock
                                                                      .isPositive!
                                                                  ? Colors.green
                                                                  : Colors.red,
                                                              // fontWeight: FontWeight.bold,
                                                              fontSize: 18),
                                                        ),
                                                        SizedBox(
                                                          height: 4,
                                                        ),
                                                        (webSocketServiceProvider.updatedAtList[(stock.wlTickerId)] == null || webSocketServiceProvider.updatedAtList[(stock.wlTickerId)] == "null")
                                                            ?Container():Text(
                                                          "${webSocketServiceProvider.updatedAtList[stock.wlTickerId]}",
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.grey),
                                                        ),
                                                        // Text(
                                                        //   (stock.change == null)
                                                        //       ? ""
                                                        //       : '${stock.change!.replaceAll("-", "")}%',
                                                        //   // '${currencyConstantsProvider.currency}${stock['price'].toStringAsFixed(2)}',
                                                        //   // '${stock['exchange']}',
                                                        //   style: TextStyle(
                                                        //     fontSize: 14,
                                                        //     color: Colors
                                                        //         .grey[600],
                                                        //   ),
                                                        // ),
                                                      ],
                                                    ),
                                                    Icon(
                                                      stock.isPositive!
                                                          ? Icons.arrow_drop_up
                                                          : Icons
                                                              .arrow_drop_down,
                                                      color: stock.isPositive!
                                                          ? Colors.green
                                                          : Colors.red,
                                                      size: 25,
                                                    ),
                                                    SizedBox(height: 4),
                                                    Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        GestureDetector(
                                                          onTap: () {
                                                            setState(() {
                                                              watchlistProvider
                                                                  .removeWatchList(
                                                                      stock
                                                                          .wlId!
                                                                          .toString(),
                                                                      stock
                                                                          .wlTickerId!
                                                                          .toString())
                                                                  .then(
                                                                      (onValue) {
                                                                watchlistProvider
                                                                    .watchList
                                                                    .removeAt(
                                                                        index);
                                                              });
                                                            });
                                                          },
                                                          child: Icon(
                                                              Icons
                                                                  .remove_circle_outline,
                                                              color:
                                                                  Colors.grey,
                                                              size: 20),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 8, right: 8.0),
                                        child: Divider(
                                          height: 1,
                                          color: Colors.grey,
                                        ),
                                      )
                                    ],
                                  );
                                },
                              ),
                        SizedBox(
                          height: 20,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            CustomHomeAppBarWithProvider(
                backButton: false, leadingAction: _triggerDrawer),
          ],
        ),
      ),
    );
  }
}
