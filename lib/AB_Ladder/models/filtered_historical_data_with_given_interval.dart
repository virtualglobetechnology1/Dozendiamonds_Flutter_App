class FilteredHistoricalDataWithGivenInterval {
  List<double> filteredData;
  double maxHistoricalValues;
  double minHistoricalValues;
  Map<int, String> xAxisDateLabels;

  FilteredHistoricalDataWithGivenInterval(this.filteredData,
      this.maxHistoricalValues, this.minHistoricalValues, this.xAxisDateLabels);
}
