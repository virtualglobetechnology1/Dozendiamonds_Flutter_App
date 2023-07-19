// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class ValueCashDetailDialog extends StatefulWidget {
  final int index;
  const ValueCashDetailDialog({
    Key? key,
    required this.index,
  }) : super(key: key);

  @override
  State<ValueCashDetailDialog> createState() => _ValueCashDetailDialogState();
}

class _ValueCashDetailDialogState extends State<ValueCashDetailDialog> {
  Widget detailStockValue(
      String stocksName, String qtyName, String valueOfStocks) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            stocksName,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.normal,
            ),
          ),
          Text(
            qtyName,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.normal,
            ),
          ),
          Text(
            valueOfStocks,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(7),
        side: const BorderSide(
          color: Colors.white,
          width: 1,
        ),
      ),
      actionsAlignment: MainAxisAlignment.center,
      backgroundColor: const Color(0xFF15181F),
      actions: [
        Container(
          margin: const EdgeInsets.fromLTRB(20, 20, 20, 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Stock Name",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Stocks Qty",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Value",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        const Divider(
          color: Colors.white70,
          endIndent: 20,
          indent: 20,
          height: 0.1,
          thickness: 0.5,
        ),
        const SizedBox(
          height: 20,
        ),
        if (widget.index == 1)
          detailStockValue("HDFCBANK", "19", "₹ 2,964")
        else if (widget.index == 2)
          detailStockValue("AXISBANK", "7", "₹ 1,232")
        else
          detailStockValue("INDUSBANK", "10", "₹ 1,860"),
      ],
    );
  }
}
