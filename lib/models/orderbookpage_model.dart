class OrderBookPageModel {
  final String date;
  final String time;
  final String price;
  final String cost;
  final String noOfStocks;
  final String buyOrSellIcon;
  bool isSelected;
  final bool isInProfit;

  OrderBookPageModel({
    required this.date,
    required this.time,
    required this.price,
    required this.cost,
    required this.noOfStocks,
    required this.buyOrSellIcon,
    this.isSelected = false,
    this.isInProfit = false,
  });
}
