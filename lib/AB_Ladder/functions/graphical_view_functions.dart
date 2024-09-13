import 'dart:math';

import 'package:dozen_diamond/AB_Ladder/models/filtered_historical_data_with_given_interval.dart';
import 'package:dozen_diamond/AB_Ladder/models/ladder_steps_for_plot.dart';
import 'package:dozen_diamond/AB_Ladder/models/stock_historical_data_response.dart';

FilteredHistoricalDataWithGivenInterval
    filterHistoricalDataWithGivenTimeInterval(int minuteInterval,
        StockHistoricalDataResponse unfilteredHistoricalData) {
  int dateLabelIndex = 1;
  Map<int, String> dateLabels = Map();
  List<double> filteredHistoricalData = [];
  for (var i = 0; i < unfilteredHistoricalData.totalCount!; i++) {
    if (i % minuteInterval == 0) {
      final closePriceString =
          (unfilteredHistoricalData.data![i].close).toString();
      final closePrice = double.parse(closePriceString);
      filteredHistoricalData.add(closePrice);
      dateLabels[dateLabelIndex] = unfilteredHistoricalData.data![i].date!;
      dateLabelIndex++;
    }
  }

  final maximumHistoricalValue = filteredHistoricalData.reduce(max);
  final minimumHistoricalValue = filteredHistoricalData.reduce(min);
  return FilteredHistoricalDataWithGivenInterval(filteredHistoricalData,
      maximumHistoricalValue, minimumHistoricalValue, dateLabels);
}

LadderStepsForPlot determineHorizontalLadderSteps(
    List<double> stepsAboveInitialBuy,
    List<double> stepsBelowInitialBuy,
    double maxHistoricalValue,
    double minHistoricalValue,
    double stepSize) {
  List<double> ladderStepsToBeIncluded = [];
  for (var i in stepsAboveInitialBuy) {
    if (i <= maxHistoricalValue && i >= minHistoricalValue) {
      ladderStepsToBeIncluded.add(i);
    }
  }
  for (var i in stepsBelowInitialBuy) {
    if (i >= minHistoricalValue && i <= maxHistoricalValue) {
      ladderStepsToBeIncluded.add(i);
    }
  }
  final firstLadderValue = ladderStepsToBeIncluded.first;
  final lastLadderValue = ladderStepsToBeIncluded.last;

  double maxYValueForPlot =
      firstLadderValue + (stepSize / 2) < maxHistoricalValue
          ? maxHistoricalValue
          : firstLadderValue + (stepSize / 2);
  double minYValueForPlot =
      lastLadderValue - (stepSize / 2) > minHistoricalValue
          ? minHistoricalValue
          : lastLadderValue - (stepSize / 2);

  return LadderStepsForPlot(
      ladderStepsToBeIncluded, maxYValueForPlot, minYValueForPlot);
}

void determinePointsBeforeAndAfterIntersectingCurrentPrice(
    List<double> filteredHistoricalData, double currentPrice) {
  List<Map<String, dynamic>> pointsBeforeAndAfterIntersection = [];
  for (var i = 0; i < filteredHistoricalData.length; i++) {
    if (i + 1 < filteredHistoricalData.length) {
      if (filteredHistoricalData[i] < currentPrice &&
          filteredHistoricalData[i + 1] >= currentPrice) {
        pointsBeforeAndAfterIntersection.add({
          "x1": i + 1,
          "y1": filteredHistoricalData[i],
          "x2": i + 2,
          "y2": filteredHistoricalData[i + 1],
          "Y": currentPrice
        });
      }
      if (filteredHistoricalData[i] > currentPrice &&
          filteredHistoricalData[i + 1] <= currentPrice) {
        pointsBeforeAndAfterIntersection.add({
          "x1": i + 1,
          "y1": filteredHistoricalData[i],
          "x2": i + 2,
          "y2": filteredHistoricalData[i + 1],
          "Y": currentPrice
        });
      }
    }
  }
}

void determinePointsBeforeAndAfterIntersectingLadderSteps(
    List<double> ladderSteps,
    List<double> filteredHistoricalData,
    double currentPrice) {
  List<Map<String, dynamic>> pointsBeforeAndAfterIntersection = [];
  for (var element in ladderSteps) {
    if (element != currentPrice) {
      for (var i = 0; i < filteredHistoricalData.length; i++) {
        if (i + 1 < filteredHistoricalData.length) {
          if (filteredHistoricalData[i] < element &&
              filteredHistoricalData[i + 1] >= element) {
            pointsBeforeAndAfterIntersection.add({
              "x1": i + 1,
              "y1": filteredHistoricalData[i],
              "x2": i + 2,
              "y2": filteredHistoricalData[i + 1],
              "Y": element
            });
          }
          if (filteredHistoricalData[i] > element &&
              filteredHistoricalData[i + 1] <= element) {
            pointsBeforeAndAfterIntersection.add({
              "x1": i + 1,
              "y1": filteredHistoricalData[i],
              "x2": i + 2,
              "y2": filteredHistoricalData[i + 1],
              "Y": element
            });
          }
        }
      }
    }
  }
}
