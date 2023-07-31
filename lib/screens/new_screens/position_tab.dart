import 'package:dozen_diamond/Provider/api_data_provider.dart';
import 'package:flutter/material.dart';

import '../../models/api_models/get_all_position_response.dart';

class PositionsTab extends StatefulWidget {
  const PositionsTab({super.key});

  @override
  State<PositionsTab> createState() => _PositionsTabState();
}

class _PositionsTabState extends State<PositionsTab> {
  List<bool> activePositionVisible = [];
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

  Future<void> closePositionDialog(String? stockName, int? quantity) {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('Close position for $stockName'),
            content: Text(
                'Are you sure you want to close postion for $stockName \n Total quantity: $quantity'),
            actions: [
              Row(
                children: [
                  SizedBox(
                    width: 5,
                  ),
                  Expanded(
                    child: ElevatedButton(
                        onPressed: () async {}, child: Text('Proceed')),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text('Cancel'),
                      style: OutlinedButton.styleFrom(
                          side: BorderSide(
                        color: Colors.blue,
                      )),
                    ),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                ],
              )
            ],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(7),
              side: const BorderSide(
                color: Colors.white,
                width: 1,
              ),
            ),
            actionsAlignment: MainAxisAlignment.center,
            backgroundColor: const Color(0xFF15181F),
          );
        });
  }

  Widget positionUI(int index) {
    activePositionVisible.add(false);
    return InkWell(
      onTap: () {
        setState(() {
          activePositionVisible[index] = !activePositionVisible[index];
          for (var i = 0; i < activePositionVisible.length; i++) {
            if (i != index) {
              activePositionVisible[i] = false;
            }
          }
        });
      },
      child: Container(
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
            ),
            Text(
              "Total profit: 0 ₹",
              style: const TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            Text(
              "Total loss: 0 ₹",
              style: const TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
            ),
            Visibility(
                visible: activePositionVisible[index],
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            activePositionVisible[index] = false;
                          });
                          closePositionDialog(
                              getAllPositionResponse?.data?[index].posStockName,
                              getAllPositionResponse
                                  ?.data?[index].posTotalBuyQty);
                        },
                        child: Text(
                          'Close position',
                          // style: TextStyle(color: Colors.red),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() {
                            activePositionVisible[index] = false;
                          });
                        },
                        child: Text(
                          'Cancel',
                          style: TextStyle(color: Colors.blue),
                        ),
                        style: OutlinedButton.styleFrom(
                            side: BorderSide(
                          color: Colors.blue,
                        )),
                      ),
                    ),
                  ],
                )),
          ],
        ),
      ),
      splashColor: Colors.transparent,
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
