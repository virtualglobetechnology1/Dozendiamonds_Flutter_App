import 'package:dozen_diamond/global/constants/device_aspect_ration.dart';

import '../../ZI_search/models/add_sector_wise_stock_list.dart';
import '../../ZI_search/screens/stock_by_sector_page.dart';
import 'package:flutter/material.dart';

import '../services/search_rest_api_service.dart';

class SectorWiseStockListDialog extends StatefulWidget {
  final BuildContext activityContext;

  final Function updateIndex;
  const SectorWiseStockListDialog(
      {Key? key, required this.activityContext, required this.updateIndex})
      : super(key: key);

  @override
  State<SectorWiseStockListDialog> createState() =>
      _SectorWiseStockListDialogState();
}

class _SectorWiseStockListDialogState extends State<SectorWiseStockListDialog> {
  final List<SectorWiseStockListModel> sectorWiseStockList = [
    // SectorWiseStockListModel(
    //     stockName: "Automotive", route: const BankingSectorStockSelectedPage()),
    // SectorWiseStockListModel(
    //     stockName: "Banking/Finance",
    //     route: const BankingSectorStockSelectedPage()),
    // SectorWiseStockListModel(
    //     stockName: "Cement/Construction",
    //     route: const CementConstructionSectorStockSelectedPage()),
    // SectorWiseStockListModel(
    //     stockName: "Chemicals", route: const ChemicalSectorStockSelectedPage()),
    // SectorWiseStockListModel(
    //     stockName: "Conglomerates",
    //     route: const ChemicalSectorStockSelectedPage()),
    // SectorWiseStockListModel(
    //     stockName: "Cons Durable",
    //     route: const ChemicalSectorStockSelectedPage()),
    // SectorWiseStockListModel(
    //     stockName: "Cons Non-Durable",
    //     route: const ChemicalSectorStockSelectedPage()),
    // SectorWiseStockListModel(
    //     stockName: "Engineering",
    //     route: const ChemicalSectorStockSelectedPage()),
    // SectorWiseStockListModel(
    //     stockName: "Food & Beverage",
    //     route: const ChemicalSectorStockSelectedPage()),
    // SectorWiseStockListModel(
    //     stockName: "Gold ETF", route: const ChemicalSectorStockSelectedPage()),
    // SectorWiseStockListModel(
    //     stockName: "Technology",
    //     route: const ChemicalSectorStockSelectedPage()),
    // SectorWiseStockListModel(
    //     stockName: "Manufacturing",
    //     route: const ChemicalSectorStockSelectedPage()),
    // SectorWiseStockListModel(
    //     stockName: "Media", route: const ChemicalSectorStockSelectedPage()),
    // SectorWiseStockListModel(
    //     stockName: "Metals & Mining",
    //     route: const ChemicalSectorStockSelectedPage()),
    // SectorWiseStockListModel(
    //     stockName: "Miscellaneous",
    //     route: const ChemicalSectorStockSelectedPage()),
    // SectorWiseStockListModel(
    //     stockName: "Miscellaneous",
    //     route: const ChemicalSectorStockSelectedPage()),
    // SectorWiseStockListModel(
    //     stockName: "Oil & Gas", route: const ChemicalSectorStockSelectedPage()),
    // SectorWiseStockListModel(
    //     stockName: "Pharmaceuticals",
    //     route: const ChemicalSectorStockSelectedPage()),
    // SectorWiseStockListModel(
    //     stockName: "Retail/Real Estate",
    //     route: const ChemicalSectorStockSelectedPage()),
    // SectorWiseStockListModel(
    //     stockName: "Services", route: const ChemicalSectorStockSelectedPage()),
    // SectorWiseStockListModel(
    //     stockName: "Telecom", route: const ChemicalSectorStockSelectedPage()),
    // SectorWiseStockListModel(
    //     stockName: "Tobacco", route: const ChemicalSectorStockSelectedPage()),
    // SectorWiseStockListModel(
    //     stockName: "Utilities", route: const ChemicalSectorStockSelectedPage()),
  ];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _sectorWiseStock();
  }

  void _sectorWiseStock() async {
    SearchRestApiService().getSectorWiseStockList().then((res) {
      try {
        if (mounted) {
          setState(() {
            isLoading = false;
          });
        }
        for (var i = 0; i < res!.length; i++) {
          sectorWiseStockList.add(
            SectorWiseStockListModel(
              stockName: res[i].secName!,
              route: StockBySectorPage(
                  refreshProviderState: true,
                  selectedSector: res[i].secName!,
                  updateIndex: widget.updateIndex),
              // BankingSectorStockSelectedPage(),
            ),
          );
        }
      } catch (e) {
        print(e.toString());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: const Color(0xff1c1c1c),
      child: Container(
        width: DeviceAspectRatio(context: context).largeScreenWidth,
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
                    color: Colors.white,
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
                      "Select Sector To Continue!",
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
              child: isLoading
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: Colors.white,
                      ),
                    )
                  : ClipRRect(
                      borderRadius:
                          BorderRadius.vertical(bottom: Radius.circular(20)),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: sectorWiseStockList
                              .map(
                                (e) => Column(
                                  children: [
                                    Container(
                                      margin: EdgeInsets.zero,
                                      // shape: RoundedRectangleBorder(
                                      //   borderRadius: BorderRadius.circular(
                                      //     0,
                                      //   ),
                                      // ),
                                      // elevation: 20,
                                      color: Colors.transparent,
                                      child: ListTile(
                                        // contentPadding: EdgeInsets.zero,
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
                                          await Navigator.of(context).push(
                                            // widget.activityContext,
                                            MaterialPageRoute(
                                              builder: (_) => e.route,
                                            ),
                                          );
                                          Navigator.pop(context);
                                          // Navigator.of(context).pop(test);
                                          // print("test$test");
                                        },
                                      ),
                                    ),
                                    // ElevatedButton(onPressed: _sectorWiseStock, child: Text("hi")),
                                    // const SizedBox(
                                    //   height: 0,
                                    // ),
                                    // const Padding(
                                    //   padding: EdgeInsets.symmetric(horizontal: 8.0),
                                    //   child: Divider(
                                    //     color: Colors.transparent,
                                    //     height: 0,
                                    //     thickness: 0.5,
                                    //   ),
                                    // )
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
  }
}
