class OrderBookModel {
  final String pSize;
  final String bid;
  final String ask;
  final String sSize;

  OrderBookModel({
    required this.ask,
    required this.bid,
    required this.pSize,
    required this.sSize,
  });
}
