import 'dart:async';

import 'package:dozen_diamond/ZB_accountInfoBar/stateManagement/custom_home_app_bar_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../DD_Navigation/widgets/nav_drawer.dart';
import '../../Settings/stateManagement/theme_provider.dart';
import '../../global/constants/currency_constants.dart';
import '../../global/functions/screenWidthRecoginzer.dart';
import '../../global/widgets/custom_container.dart';
import '../../socket_manager/stateManagement/web_socket_service_provider.dart';
import '../stateManagement/watchlist_provider.dart';

class WatchlistScreenNew extends StatefulWidget {
  final Function updateIndex;
  final bool isAuthenticationPresent;
  const WatchlistScreenNew(
      {super.key,
        this.isAuthenticationPresent = false,
        required this.updateIndex});

  @override
  State<WatchlistScreenNew> createState() => _WatchlistScreenNewState();
}

class _WatchlistScreenNewState extends State<WatchlistScreenNew> {

  late CustomHomeAppBarProvider customHomeAppBarProvider;
  late WatchlistProvider watchlistProvider;
  late WebSocketServiceProvider webSocketServiceProvider;
  late ThemeProvider themeProvider;

  final GlobalKey<ScaffoldState> _key = GlobalKey();

  late Stream<String> _timeStream;
  // late FocusNode searchStockFocusNode;

  void _triggerDrawer() {
    _key.currentState!.openDrawer();
  }

  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    Provider.of<WatchlistProvider>(context, listen: false).fetchWatchList();
    Provider.of<WatchlistProvider>(context, listen: false).searchedStockNameTextController.addListener(_onSearchChanged);

    _timeStream = Stream.periodic(Duration(seconds: 1), (_) {
      return _formattedCurrentTime();
    });
    // searchStockFocusNode = FocusNode();

  }

  String _formattedCurrentTime() {
    final now = DateTime.now();
    return DateFormat('hh:mm:ss a').format(now);
    // return "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}";
  }

  @override
  void dispose() {
    Provider.of<WatchlistProvider>(context, listen: false).searchedStockNameTextController.removeListener(_onSearchChanged);
    Provider.of<WatchlistProvider>(context, listen: false).searchedStockNameTextController.dispose();
    _debounce?.cancel();
    // searchStockFocusNode.dispose();
    super.dispose();
  }

  String oldStockName = '';

  void _onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      // Call your API here
      print('Search query: ${Provider.of<WatchlistProvider>(context, listen: false).searchedStockNameTextController.text}');
      if(Provider.of<WatchlistProvider>(context, listen: false).searchedStockNameTextController.text.length > 1) {
        if(oldStockName != Provider.of<WatchlistProvider>(context, listen: false).searchedStockNameTextController.text) {
          oldStockName = Provider.of<WatchlistProvider>(context, listen: false).searchedStockNameTextController.text;
          watchlistProvider.searchStock(Provider.of<WatchlistProvider>(context, listen: false).searchedStockNameTextController.text);
        }

      } else {
        watchlistProvider.searchedStockList.clear();
        watchlistProvider.isSearchingStock = false;
      }
    });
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

    return SafeArea(
        child: Center(
          child: Stack(
            children: [
              Center(
                child: Container(
                    color: (themeProvider.defaultTheme)
                        ? Color(0XFFF5F5F5)
                        : Colors.transparent,
                  width: screenWidth,
                  child: Scaffold(
                    drawer: NavigationDrawerWidget(updateIndex: widget.updateIndex),
                    key: _key,
                    // backgroundColor: Colors.red,
                    backgroundColor: (themeProvider.defaultTheme)
                        ? Color(0XFFF5F5F5)
                        : Color(0xFF15181F),
                    appBar: PreferredSize(
                      preferredSize: Size.fromHeight(42),
                      child: AppBar(
                        backgroundColor: Color(0xff2C2C31),
                        leading: InkWell(
                          onTap: () {
                            _key.currentState!.openDrawer();
                          },
                          child: Icon(
                            Icons.menu,
                            color: Colors.white,
                          ),
                        ),
                        actions: [
                          // Icon(
                          //   Icons.lightbulb_outline,
                          //   color: Colors.white,
                          // ),

                          SizedBox(
                            width: 10,
                          ),
                        ],
                      ),
                    ),
                    body: Column(
                      children: [

                        buildTopNameSection(context, screenWidth),

                        buildEmptyWatchlistSection(context, screenWidth),
                      ],
                    ),
                  )
                )
              )
            ]
          )
        )
    );
  }

  Widget buildTopNameSection(BuildContext context, double screenWidth) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "My Watchlist",
            style: TextStyle(
              fontFamily: 'Britanica',
              fontWeight: FontWeight.w400,
              fontSize: 18,
              color: Color(0xfff0f0f0),
            ),
          ),

          Row(
            children: [
              Icon(
                Icons.search,
                size: 24,
                color: Color(0xfff0f0f0),
              ),

              SizedBox(
                width: 8,
              ),

              Icon(
                Icons.filter_list,
                size: 24,
                color: Color(0xfff0f0f0),
              ),
            ],
          )
        ],
      ),
    );
  }
  
  Widget buildEmptyWatchlistSection(BuildContext context, double screenWidth) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'lib/watchlist/assets/empty_watchlist_icon_image.png',
            fit: BoxFit.fill,
            height: 180,
            width: 180,
          ),

          SizedBox(
            height: 20,
          ),

          Text(
            "Your watchlist is empty :(",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: Color(0xfff0f0f0),
            ),
          ),

          SizedBox(
            height: 6,
          ),

          SizedBox(
            width: screenWidth - 100,
            child: Text(
              "Tap the search bar above to find, add and track stocks you're interested in.",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w300,
                fontSize: 12,
                color: Color(0xfff0f0f0),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget buildStockCard(BuildContext context, double screenWidth) {
    return CustomContainer(
      padding: 0,
      margin: EdgeInsets.zero,
      paddingEdge: EdgeInsets.zero,
      child: Row(
        children: [

        ],
      ),
    );
  }
}
