import 'package:dozen_diamond/core/assets_string.dart';
import 'package:dozen_diamond/core/custom_colors_light.dart';
import 'package:dozen_diamond/core/data_string.dart';

class AppModule {
  DataStrings get dataStrings => DataStrings();

  AssetStrings get assetsStrings => AssetStrings();

  CustomColorsLight get customColors => CustomColorsLight();

  // PreferredSizeWidget appBar(BuildContext context) =>
  //     CustomAppBar().appBar(context);
}
