import 'package:flutter/material.dart';

class DropdownItem extends StatefulWidget {
  const DropdownItem({super.key});

  @override
  State<DropdownItem> createState() => _DropdownItemState();
}

class _DropdownItemState extends State<DropdownItem> {
  String dropdownvalue = 'Stratergy 1';
  bool isVisible = false;

  var items = [
    'Stratergy 1',
    'Stratergy 2',
    'Stratergy 3',
    'Stratergy 4',
    'Stratergy 5',
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 1),
        borderRadius: BorderRadius.circular(5),
      ),
      // height: 200,
      child: DropdownButtonHideUnderline(
        child: DropdownButton(
          dropdownColor: const Color(0xFF15181F),
          value: dropdownvalue,
          isExpanded: true,
          icon: const Visibility(
            visible: false,
            child: Icon(
              Icons.arrow_downward,
            ),
          ),
          items: items.map(
            (String items) {
              return DropdownMenuItem(
                value: items,
                child: Text(
                  items,
                  style: const TextStyle(color: Colors.white),
                ),
              );
            },
          ).toList(),
          onChanged: (String? newValue) {
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(
            //     builder: (context) => const LineChartSample(
            //       isShowingMainData: true,
            //     ),
            //   ),
            // );
            setState(
              () {
                isVisible = false;
                dropdownvalue = newValue!;
              },
            );
          },
        ),
      ),
    );
  }
}
