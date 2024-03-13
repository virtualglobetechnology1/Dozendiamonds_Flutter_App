import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../global/stateManagement/app_details_provider.dart';
import '../models/get_user_stock_draft_request.dart';
import '../models/get_user_stock_draft_response.dart';
import '../services/search_rest_api_service.dart';

class SelectedStockPage extends StatefulWidget {
  const SelectedStockPage({super.key});

  @override
  State<SelectedStockPage> createState() => _SelectedStockPageState();
}

class _SelectedStockPageState extends State<SelectedStockPage> {
  bool _isLoading = true;
  List<GetUserStockDraftResponse> _selectedStockList = [];
  Future<void> getSelectedStockList() async {
    SharedPreferences.getInstance().then((pref) {
      SearchRestApiService()
          .getUserStocksDraftList(GetUserStockDraftRequest(
        regId: pref.getInt("reg_id").toString(),
      ))
          .then((value) {
        _selectedStockList = value!;
        _isLoading = false;
        _updateState();
      });
    });
  }

  void _updateState() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    getSelectedStockList();
  }

  Widget customAppBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios),
          color: Colors.white,
        ),
        Text(
          'Selected Stocks',
          style: TextStyle(fontSize: 18),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              "lib/global/assets/logos/dozendiamond_logo.jpeg",
              height: 40,
            ),
            Consumer<AppDetailsProvider>(
              builder: (context, value, child) {
                return Container(
                    margin: EdgeInsets.only(right: 0, top: 5),
                    child: Text(
                      "v ${value.packageInfo.version}",
                    ));
              },
            )
          ],
        )
      ],
    );
  }

  List<Widget> _stockListBuilder() {
    return _selectedStockList.map((stockData) {
      return Container(
        margin: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
        child: Row(
          children: [
            // Text(stockData.symExchange!),
            Text(
              stockData.symIssuerName!,
              style: TextStyle(fontSize: 18),
            ),
            // Text('\n${stockData.symIssuerName!}'),
          ],
        ),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
          child: SingleChildScrollView(
              child: Container(
        child: Column(
          children: [
            SizedBox(
                height: AppBar().preferredSize.height * 1.5,
                child: customAppBar()),
            if (_isLoading)
              CircularProgressIndicator()
            else if (_selectedStockList.isEmpty)
              Center(
                child: Text('No stocks in selected stock list'),
              )
            else
              ..._stockListBuilder()
          ],
        ),
      ))),
    );
  }
}
