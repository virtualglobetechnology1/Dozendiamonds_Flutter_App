class OptimalLadderCalculation {
  late int buySellQuantityValue;
  int? initialBuyQuantityValue;
  double? initialBuyPrice;
  late double stepSizeValue;
  double numberOfStepsAboveValue;
  double targetValue;
  late double
      averagePurchasePrice; // Mark as 'late' since it will be initialized later
  late double cashNeeded;
  double? cashLeft;
  double? priorCashAllocation;
  late double finalCashAllocation;
  double tickerPrice;
  late double initialBuyCash;
  late int numberOfStepsBelow;
  List<Map<String, dynamic>> listOfValues = [];

  // Constructor
  OptimalLadderCalculation({
    required this.initialBuyQuantityValue,
    required this.initialBuyPrice,
    required this.numberOfStepsAboveValue,
    required this.targetValue,
    required this.priorCashAllocation,
    required this.tickerPrice,
  });

  // Calculation function
  void calculations() {
    initialBuyQuantityValue =
        (numberOfStepsAboveValue * buySellQuantityValue).floor();
    stepSizeValue =
        ((targetValue - initialBuyPrice!) / numberOfStepsAboveValue);
    stepSizeValue = (stepSizeValue * 100).truncateToDouble() / 100;
    print("stepSizevalue is $stepSizeValue");
    numberOfStepsBelow = (initialBuyPrice! / stepSizeValue).floor();
    print("stepSizevalue nb steps is $numberOfStepsBelow");
    averagePurchasePrice = initialBuyPrice! / 2;
    print("initially $averagePurchasePrice and $initialBuyPrice");
    cashNeeded =
        numberOfStepsBelow * buySellQuantityValue * averagePurchasePrice;
    print(
        "stepSizevalue cashNeeded is $cashNeeded and $numberOfStepsBelow * $buySellQuantityValue * $averagePurchasePrice");
    print(
        "numbers: $numberOfStepsBelow and $buySellQuantityValue and $averagePurchasePrice");
    cashLeft =
        priorCashAllocation! - initialBuyQuantityValue! * initialBuyPrice!;

    // print(
    //     "buySellQuantityValue: $buySellQuantityValue, initialBuyQuantityValue: $initialBuyQuantityValue, stepSizeValue: $stepSizeValue, numberOfStepsBelow: $numberOfStepsBelow, averagePurchasePrice: $averagePurchasePrice, cashNeeded: $cashNeeded, cashLeft: $cashLeft ");

    int d = buySellQuantityValue;
    double p = tickerPrice;
    double n = numberOfStepsAboveValue.toDouble();
    double t = targetValue;

    finalCashAllocation = d * p * (n + ((p * n / (t - p)).floor()) / 2);
    print(
        'finding error in finalCashAllocation d: $d, p: $p, n: $n, t: $t, finalCashAllocation: $finalCashAllocation');
    initialBuyCash = initialBuyQuantityValue! * tickerPrice;
  }

  // Calculate optimal parameters function
  void calculateOptimalParameters() {
    while (true) {
      print("in the loop");
      if (cashNeeded > cashLeft!) {
        numberOfStepsAboveValue--;
        calculations();
        print(
            "finding error in finalCashAllocation ---------------------------------------72");
        if (cashLeft! > cashNeeded) {
          calculations();
          print(
              "finding error in finalCashAllocation ---------------------------------------75");
          _addCurrentValuesToList();
          break;
        }
      } else if (cashLeft! > cashNeeded) {
        numberOfStepsAboveValue++;
        calculations();
        print(
            "finding error in finalCashAllocation ---------------------------------------82");
        if (cashNeeded > cashLeft!) {
          numberOfStepsAboveValue--;
          calculations();
          print(
              "finding error in finalCashAllocation ---------------------------------------86");
          _addCurrentValuesToList();
          break;
        }
      } else {
        calculations();
        _addCurrentValuesToList();
        break;
      }
    }
  }

  // Add the current values to the listOfValues
  void _addCurrentValuesToList() {
    listOfValues.add({
      "numberOfStepsAbove": numberOfStepsAboveValue,
      "numberOfStepsBelow": numberOfStepsBelow,
      "buySellQuantityValue": buySellQuantityValue,
      "initialBuyQuantityValue": initialBuyQuantityValue,
      "stepSizeValue": stepSizeValue,
      "averagePurchasePrice": averagePurchasePrice,
      "cashNeeded": cashNeeded,
      "cashLeft": cashLeft,
      "finalCashAllocation": finalCashAllocation,
      "initialBuyCash": initialBuyCash
    });
  }

  // Calculate Ladder Parameter function
  Map<String, dynamic> calculateLadderParameter() {
    double numberOfStepsAboveTemp = numberOfStepsAboveValue;
    int initialBuyQtyTemp = initialBuyQuantityValue ?? 0;
    buySellQuantityValue =
        (((initialBuyQtyTemp) ?? 0) / numberOfStepsAboveTemp).ceil();
    print(
        "here is your buySellQuantity in the calculation ceil $buySellQuantityValue and $numberOfStepsAboveValue and $numberOfStepsAboveTemp ");
    calculations();
    calculateOptimalParameters();
    print("the cashNeeded you are serach for 1st $cashNeeded and $cashLeft");
    buySellQuantityValue =
        ((initialBuyQtyTemp ?? 0.0) / numberOfStepsAboveTemp).floor();
    if (buySellQuantityValue != 0) {
      print(
          "here is your buySellQuantity in the calculation floor $buySellQuantityValue and $initialBuyQtyTemp and $numberOfStepsAboveTemp ");
      calculations();
      calculateOptimalParameters();
      print(
          "the cashNeeded you are serach for 2nd $cashNeeded and $cashLeft and $listOfValues");
    }

    // Compare and assign the best results
    if (listOfValues.length == 2) {
      if (listOfValues[0]['finalCashAllocation'] >
          listOfValues[1]['finalCashAllocation']) {
        return _assignValuesFromList(0);
      } else {
        return _assignValuesFromList(1);
      }
    } else {
      return _assignValuesFromList(0);
    }
  }

  // Helper method to assign values from the list
  Map<String, dynamic> _assignValuesFromList(int index) {
    numberOfStepsAboveValue = listOfValues[index]['numberOfStepsAbove'];
    numberOfStepsBelow = listOfValues[index]['numberOfStepsBelow'];
    buySellQuantityValue = listOfValues[index]['buySellQuantityValue'];
    initialBuyQuantityValue = listOfValues[index]['initialBuyQuantityValue'];
    stepSizeValue = listOfValues[index]['stepSizeValue'];
    averagePurchasePrice = listOfValues[index]['averagePurchasePrice'];
    cashNeeded = listOfValues[index]['cashNeeded'];
    cashLeft = listOfValues[index]['cashLeft'];
    finalCashAllocation = listOfValues[index]['finalCashAllocation'];
    initialBuyCash = listOfValues[index]['initialBuyCash'];

    return {
      'numberOfStepsAbove': numberOfStepsAboveValue,
      'numberOfStepsBelow': numberOfStepsBelow,
      'buySellQuantityValue': buySellQuantityValue,
      'initialBuyQuantityValue': initialBuyQuantityValue,
      'stepSizeValue': stepSizeValue,
      'averagePurchasePrice': averagePurchasePrice,
      'cashNeeded': cashNeeded,
      'cashLeft': cashLeft,
      'finalCashAllocation': finalCashAllocation,
      'initialBuyCash': initialBuyCash
    };
  }
}

// void main() {
//   // Example values for the constructor
//   int? initialBuyQuantityValue = 169;
//   double? initialBuyPrice = 4286.6;
//   int numberOfStepsAboveValue = 40;
//   double targetValue = 10000;
//   double? priorCashAllocation = 1000000;
//   double tickerPrice = 4286.6;

//   // Create an instance of OptimalLadderCalculation
//   OptimalLadderCalculation optimalLadder = OptimalLadderCalculation(
//     initialBuyQuantityValue: initialBuyQuantityValue,
//     initialBuyPrice: initialBuyPrice,
//     numberOfStepsAboveValue: numberOfStepsAboveValue,
//     targetValue: targetValue,
//     priorCashAllocation: priorCashAllocation,
//     tickerPrice: tickerPrice,
//   );

//   // Call the method to calculate ladder parameters
//   Map<String, dynamic> result = optimalLadder.calculateLadderParameter();

//   // Print the result
//   print("Optimal Ladder Parameters:");
//   print(result);
// }
