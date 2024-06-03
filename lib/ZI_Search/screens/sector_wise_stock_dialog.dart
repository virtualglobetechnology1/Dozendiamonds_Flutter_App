import 'package:dozen_diamond/global/constants/device_aspect_ration.dart';

import 'package:provider/provider.dart';

import '../../ZI_search/models/add_sector_wise_stock_list.dart';
import '../../ZI_search/screens/stock_by_sector_page.dart';
import 'package:flutter/material.dart';

import '../../global/models/http_api_exception.dart';
import '../../global/widgets/error_dialog.dart';
import '../models/get_sector_wise_stock_list_response.dart';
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
  final List<SectorWiseStockListModel> sectorWiseStockList = [];
  ApiStateProvider? _apiStateProvider;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _apiStateProvider = Provider.of(context, listen: false);
    _sectorWiseStock();
  }

  void _sectorWiseStock() async {
    try {
      List<GetSectorWiseStockListResponse>? res =
          await SearchRestApiService().getSectorWiseStockList();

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
    } on HttpApiException catch (err) {
      restApiErrorDialog(context, error: err, apiState: _apiStateProvider!);
    }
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
