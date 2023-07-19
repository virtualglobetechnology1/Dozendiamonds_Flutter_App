import 'package:dozen_diamond/Provider/api_data_provider.dart';
import 'package:flutter/material.dart';

import '../../models/api_models/get_all_position_response.dart';

class PositionsTab extends StatefulWidget {
  const PositionsTab({super.key});

  @override
  State<PositionsTab> createState() => _PositionsTabState();
}

class _PositionsTabState extends State<PositionsTab> {
  bool isError = false;
  GetAllPositionResponse? getAllPositionResponse;

  @override
  void initState() {
    super.initState();
    getAll();
  }

  void getAll() async {
    await ApiDataProvider().getAllPosition().then((res) {
      if (res?.status == true && res?.data != null) {
        if (res!.data!.isEmpty) {
          if (mounted) {
            setState(() {
              isError = true;
            });
          }
          return;
        }
      }
      setState(() {
        getAllPositionResponse = res;
      });
    });
  }

  Widget positionUI(int index) {
    return Container(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 0, top: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (getAllPositionResponse?.status == true &&
                  getAllPositionResponse?.data != []) ...[
                Text(
                  "BSE: ${getAllPositionResponse?.data?[index].posStockName}",
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ]
            ],
          ),
          Text(
            "Quantity: ${getAllPositionResponse?.data?[index].posTotalBuyQty} UNITS",
            style: const TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.normal,
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return getAllPositionResponse?.data?.isEmpty ?? true
        ? Center(
            child: isError
                ? const Text("No Data Available")
                : const CircularProgressIndicator(),
          )
        : ListView.separated(
            itemBuilder: (context, index) {
              return positionUI(index);
            },
            separatorBuilder: (context, index) {
              return const Divider(
                thickness: 1,
                color: Colors.white54,
                indent: 15,
                endIndent: 15,
              );
            },
            itemCount: getAllPositionResponse?.data?.length ?? 0,
          );
  }
}
