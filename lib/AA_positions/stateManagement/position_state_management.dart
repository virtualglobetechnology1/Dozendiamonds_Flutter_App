import 'package:provider/provider.dart';
// import '';

class PositionProvider extends ChangeNotifierProvider {
  double? totalPL;
  bool?
      activePositionVisible; // it gets false when the user presses the elevatedButton that says Close Position also it gets false when the user clicks on the cancel button beside the "Close Position" button.
}
