import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../ZY_BackendConnection/stateManagement/api_data_provider.dart';
// import '../../ZZZZZ.Notused/stateManagement/socketProvider.dart';
import '../../ZB_Account_info_bar/models/get_account_details_response.dart';
import '../../ZI_Search/models/get_stock_name_list_request.dart';
import '../../ZI_Search/models/sector_stock_selected_model.dart';
import 'package:package_info_plus/package_info_plus.dart';

class CustomAppBar extends StatefulWidget {
  final bool showExpandButton;
  final bool refreshProviderState;

  const CustomAppBar(
      {super.key,
      this.showExpandButton = false,
      this.refreshProviderState = false});

  @override
  State<CustomAppBar> createState() => _CustomAppBarState();
}

class _CustomAppBarState extends State<CustomAppBar> {
  var _isExpanded = false;
  bool isLoading = true;
  int currentPage = 1;
  GetUserAccountDetailsResponse? getUserAccountDetails;
  PackageInfo _packageInfo = PackageInfo(
    appName: 'Dozen Diamonds',
    packageName: 'Unknown',
    version: '',
    buildNumber: 'Unknown',
    buildSignature: 'Unknown',
    installerStore: 'Unknown',
  );
  @override
  void initState() {
    super.initState();
    _initPackageInfo();
    ApiDataProvider().getUserAccountDetails().then((res) {
      setState(() {
        getUserAccountDetails = res;
      });
    });
  }

  Future<void> _initPackageInfo() async {
    final info = await PackageInfo.fromPlatform();
    setState(() {
      _packageInfo = info;
    });
  }

  _ontap() {
    if (mounted) {
      setState(() {
        _isExpanded = !_isExpanded;
      });
    }
  }

  // SocketProvider _socketProvider({bool listen = true}) {
  //   return Provider.of<SocketProvider>(context, listen: listen);
  // }

  // Future<void> getStockList(int pageNunmber) async {
  //   setState(() {
  //     isLoading = true;
  //   });
  //   final res =
  //       await ApiDataProvider().getStockNameList(GetStockNameListRequest(
  //     sector: "",
  //     pageNumber: pageNunmber,
  //   ));
  //   print("truck${res?.length}");
  //   try {
  //     if (mounted) {
  //       setState(() {
  //         isLoading = false;
  //       });
  //     }
  //     final List<SectorStockSelectedModel> stockListTemp = [];
  //     for (var i = 0; i < res!.length; i++) {
  //       stockListTemp.add(
  //         SectorStockSelectedModel(
  //             symExchange: res[i].symExchange!,
  //             symGroup: res[i].symGroup!,
  //             symSecurityId: res[i].symSecurityId!,
  //             symId: res[i].symId!,
  //             currentValue: "",
  //             changeInValue: "",
  //             percentVariation: "",
  //             symSymbol: res[i].symSymbol!,
  //             stockName: res[i].symIssuerName!,
  //             subStockDetail: res[i].symSecurityName!),
  //       );
  //     }
  //     _socketProvider(listen: false).updateSectorList(stockListTemp);
  //     _socketProvider(listen: false).initSocket();
  //     Future.delayed(const Duration(milliseconds: 300)).then((value) {
  //       _socketProvider(listen: false).emitStock();
  //     });
  //   } catch (e) {
  //     print(e.toString());
  //   }
  // }

  Widget _mainAppBarContent() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: () async {
            print("jetray1: ");
            if (widget.refreshProviderState == true) {
              print("jetray");
              // await getStockList(currentPage);
            }
            Navigator.of(context).pop();
          },
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
          ),
        ),
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.15,
        ),
        InkWell(
          onTap: () {
            _ontap();
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                "NAV  ₹ ${amountToInrFormat(double.tryParse(getUserAccountDetails?.data?.usrAccuntNva ?? "0.0") ?? 0.0)}",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.normal),
              ),
              Text(
                "Primary (INR)",
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
        const SizedBox(),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              "lib/assets/logos/dozendiamond_logo.jpeg",
              fit: BoxFit.contain,
              height: MediaQuery.of(context).size.height * 0.04,
              width: MediaQuery.of(context).size.width * 0.3,
            ),
            SizedBox(
              height: 2,
            ),
            Text(
              "v${_packageInfo.version}",
              style: TextStyle(
                color: Colors.white,
              ),
            )
          ],
        ),
      ],
    );
  }

  Widget _rowElement(String title, String value, bool formatToCurrency) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white),
          ),
          formatToCurrency
              ? Text(
                  amountToInrFormat(double.tryParse(value) ?? 0.0),
                  style: const TextStyle(color: Colors.white),
                )
              : Text(
                  value,
                  style: const TextStyle(color: Colors.white),
                ),
        ],
      ),
    );
  }

  String amountToInrFormat(double amount) {
    return NumberFormat.currency(locale: 'en_IN', symbol: "").format(amount);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      height: _isExpanded ? 400 : AppBar().preferredSize.height,
      decoration: BoxDecoration(
        color: _isExpanded ? const Color(0xFF0066C0) : const Color(0xFF15181F),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      duration: const Duration(milliseconds: 200),
      child: ListView(
        physics: const NeverScrollableScrollPhysics(),
        children: [
          SizedBox(
            height: AppBar().preferredSize.height,
            child: _mainAppBarContent(),
          ),
          const SizedBox(
            height: 10,
          ),
          _rowElement(
              "NAV", getUserAccountDetails?.data?.usrAccuntNva ?? "0.0", true),
          _rowElement("Unrealized P/L",
              getUserAccountDetails?.data?.usrAccuntUnrealizedPOrL ?? "", true),
          _rowElement("Balance",
              getUserAccountDetails?.data?.usrAccuntBalance ?? "0.0", true
              // "${double.parse("50249.00") - double.parse("-1282.50")}"
              ),
          _rowElement(
              "Cash Available",
              getUserAccountDetails?.data?.usrAccuntCashAvailable ?? "0.0",
              true),
          _rowElement(
              "Realized P/L",
              getUserAccountDetails?.data?.usrAccuntRealizedPOrL ?? "0.0",
              true),
          _rowElement(
              "Position Value",
              getUserAccountDetails?.data?.usrAccuntPositionValue ?? "0.0",
              true),
          _rowElement(
              "Open trades cost",
              getUserAccountDetails?.data?.userAccntOpenTradeGain ?? "0.0",
              true),
          Divider(
            color: Colors.white,
            thickness: 2,
            height: 13,
            endIndent: 5,
            indent: 5,
          ),
          _rowElement(
              "Number of tickers",
              getUserAccountDetails?.data?.userAccntNumOfTickers.toString() ??
                  "0",
              false),
          _rowElement(
              "Active ladders",
              getUserAccountDetails?.data?.userAccntActiveLadders.toString() ??
                  "0",
              false),
          _rowElement(
              "Inactive ladders",
              getUserAccountDetails?.data?.userAccntInactiveLadders
                      .toString() ??
                  "0",
              false),
          _rowElement(
              "Trades",
              getUserAccountDetails?.data?.usrAccuntTrade.toString() ?? "0",
              false),
          _rowElement(
              "Orders",
              getUserAccountDetails?.data?.usrAccuntOrders.toString() ?? "0",
              false),
        ],
      ),
    );
  }
}
