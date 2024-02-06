import '../../reusableConstantServices/constants/assets_string.dart';
import '../../reusableConstantServices/constants/custom_colors_light.dart';
import '../../reusableConstantServices/constants/data_string.dart';

class AppModule {
  DataStrings get dataStrings => DataStrings();

  AssetStrings get assetsStrings => AssetStrings();

  CustomColorsLight get customColors => CustomColorsLight();

  // PreferredSizeWidget appBar(BuildContext context) =>
  //     CustomAppBar().appBar(context);
}
