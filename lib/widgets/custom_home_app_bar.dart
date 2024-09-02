import 'package:dozen_diamond/models/api_models/get_account_details_response.dart';
import 'package:flutter/material.dart';

import '../Provider/api_data_provider.dart';

class CustomHomePageAppBar extends StatefulWidget {
  final Function leadingAction;
  final bool backButton;
  CustomHomePageAppBar(
      {super.key, required this.leadingAction, this.backButton = false});

  @override
  State<CustomHomePageAppBar> createState() => _CustomHomePageAppBarState();
}

class _CustomHomePageAppBarState extends State<CustomHomePageAppBar> {
  var _isExpanded = false;

  GetUserAccountDetailsResponse? getUserAccountDetails;

  @override
  void initState() {
    super.initState();
    print("books");
    ApiDataProvider().getUserAccountDetails().then((res) {
      setState(() {
        getUserAccountDetails = res;
      });
      print("kitab: ${getUserAccountDetails?.data?.usrAccuntRealizedPOrL}");
    });
  }

  _ontap() {
    if (mounted) {
      setState(() {
        _isExpanded = !_isExpanded;
      });
    }
  }

  Widget _mainAppBarContent() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        widget.backButton
            ? IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(
                  Icons.arrow_back_ios,
                  color: Colors.white,
                ),
              )
            : IconButton(
                onPressed: () {
                  widget.leadingAction();
                },
                icon: const Icon(
                  Icons.menu,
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
                "₹${getUserAccountDetails?.data?.usrAccuntNva ?? ""}",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
              Text(
                "Primary (INR)",
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
        const SizedBox(),
        Image.asset(
          "lib/assets/logos/dozendiamond_logo.jpeg",
          fit: BoxFit.contain,
          height: MediaQuery.of(context).size.height * 0.04,
          width: MediaQuery.of(context).size.width * 0.3,
        ),
      ],
    );
  }

  Widget _rowElement(String title, String value) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white),
          ),
          Text(
            value,
            style: const TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      height: _isExpanded ? 290 : AppBar().preferredSize.height,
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
          _rowElement("NAV", getUserAccountDetails?.data?.usrAccuntNva ?? ""),
          _rowElement("Total Cash Available",
              getUserAccountDetails?.data?.usrAccuntTca ?? ""),
          _rowElement("Unrealized P/L",
              getUserAccountDetails?.data?.usrAccuntUnrealizedPOrL ?? ""),
          _rowElement(
              "Balance", getUserAccountDetails?.data?.usrAccuntBalance ?? ""
              // "${double.parse("50249.00") - double.parse("-1282.50")}"
              ),
          _rowElement("Realized P/L",
              getUserAccountDetails?.data?.usrAccuntRealizedPOrL ?? ""),
          _rowElement("Position Value",
              getUserAccountDetails?.data?.usrAccuntPositionValue ?? ""),
          _rowElement(
              "Trades", getUserAccountDetails?.data?.usrAccuntTrade ?? ""),
          _rowElement(
              "Orders", getUserAccountDetails?.data?.usrAccuntOrders ?? ""),
        ],
      ),
    );
  }
}
