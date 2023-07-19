import 'package:dozen_diamond/Provider/api_data_provider.dart';
import 'package:flutter/material.dart';

import '../models/api_models/get_searching_stocks_by_name_request.dart';
import '../models/search_by_name_model.dart';

class CustomSearchDelegate extends SearchDelegate {
  bool value = false;
  int currentPage = 1;
  void searchingStocKByName(int pageNumber, String stockName) {
    ApiDataProvider()
        .getSearchingStocksByName(GetSearchingStocksByNameRequest(
            pageNumber: pageNumber, stockName: stockName))
        .then((res) {
      try {
        if (res?.status == true) {
          final List<SearchByNameModel> searchByName = [];
          for (var i = 0; i < res!.data!.length; i++) {
            searchByName.add(SearchByNameModel(
              symId: res.data![i].symId ?? 0,
              symIssuerName: res.data![i].symIssuerName ?? "",
              symSecurityId: res.data![i].symSecurityId ?? "",
              symSecurityName: res.data![i].symSectorName ?? "",
            ));
          }
        }
      } catch (e) {
        print(e.toString());
      }
    });
  }

  List<String> searchStocks = [
    "TECHM TECH MAHINDRA",
    "INFOSYS",
    "HDFCBANK",
    "INDUSBANK",
    "ICICIBANK",
    "AMBALALSA",
    "CIPLA",
    "DRREDDY",
    "PGHIL",
    "LUPIN",
    "LYKALABS",
    "MOREPENLAB",
    "TORNTPHARM",
  ];

  // first overwrite to
  // clear the search text

  @override
  ThemeData appBarTheme(BuildContext context) {
    final ThemeData theme = Theme.of(context).copyWith(
      textTheme: const TextTheme(
        titleLarge: TextStyle(
          color: Colors.black,
          fontSize: 18.0,
        ),
      ),
    );
    return theme;
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      Container(
        margin: const EdgeInsets.only(top: 100),
        child: IconButton(
          onPressed: () {
            query = '';
          },
          icon: const Icon(
            Icons.clear,
          ),
        ),
      )
    ];
  }

  // second overwrite to pop out of search menu
  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        searchingStocKByName(currentPage, query);
        close(context, null);
      },
      icon: const Icon(
        Icons.arrow_back_ios,
        color: Colors.black,
      ),
    );
  }

// third overwrite to show query result
  @override
  Widget buildResults(BuildContext context) {
    List<String> matchQuery = [];
    for (var stockName in searchStocks) {
      if (stockName.toLowerCase().contains(query.toLowerCase())) {
        matchQuery.add(stockName);
      }
    }
    return ListView.builder(
      itemCount: matchQuery.length,
      itemBuilder: (context, index) {
        var result = matchQuery[index];
        return ListTile(
          title: Text(
            result,
            style: const TextStyle(color: Colors.black),
          ),
        );
      },
    );
  }

// last overwrite to show the
  // querying process at the runtime
  @override
  Widget buildSuggestions(BuildContext context) {
    List<String> matchQuery = [];
    for (var stockName in searchStocks) {
      if (stockName.toLowerCase().contains(query.toLowerCase())) {
        matchQuery.add(stockName);
      }
    }
    return ListView.builder(
      itemCount: matchQuery.length,
      itemBuilder: (context, index) {
        var result = matchQuery[index];
        return ListTile(
          title: Text(
            result,
            style: const TextStyle(color: Colors.white),
          ),
          subtitle: Text(
            result,
            style: const TextStyle(color: Colors.white),
          ),
          trailing: Theme(
            data: ThemeData(unselectedWidgetColor: Colors.white),
            child: Checkbox(
              value: value,
              onChanged: (value) {},
            ),
          ),
        );
      },
    );
  }
}
