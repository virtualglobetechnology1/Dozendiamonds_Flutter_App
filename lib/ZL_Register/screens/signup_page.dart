import 'package:provider/provider.dart';

import '../../global/widgets/error_dialog.dart';
import '../../reusableConstantServices/notknown/helper.dart';
import '../../ZL_register/models/mobile_number_codes_model.dart';
import '../../login/screens/login_page.dart';
import '../../ZL_register/widgets/custom_drop_down.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../reusableConstantServices/constants/custom_colors_light.dart';
import 'package:validators/validators.dart';

import '../models/get_resgistered_user_request.dart';
import '../services/signup_rest_api_service.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({Key? key}) : super(key: key);

  @override
  State<SignUpPage> createState() => _SingUpPageState();
}

class _SingUpPageState extends State<SignUpPage> {
  ApiStateProvider? _apiStateProvider;
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();

  TextEditingController mobilenoController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmpasswordController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController genderController = TextEditingController();
  TextEditingController numberController = TextEditingController();

  bool _isObscure = true;
  bool _isObscure2 = true;
  final bool _isObscure1 = false;

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  // final _formfield = GlobalKey<FormState>();

  MobileNumberCodeModel? selectedMobileNumberCode;
  @override
  void initState() {
    super.initState();
    _apiStateProvider = Provider.of(context, listen: false);
  }

  final List<MobileNumberCodeModel> mobileNumberCodes = [
    MobileNumberCodeModel(
        countryCode: "+91",
        countryName: "India",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/ind.png"),
    MobileNumberCodeModel(
        countryCode: "+1",
        countryName: "United States",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/usa.png"),
    MobileNumberCodeModel(
        countryCode: "+93",
        countryName: "Afganistan",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/afg.png"),
    MobileNumberCodeModel(
        countryCode: "+355",
        countryName: "Albania",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/alb.png"),
    MobileNumberCodeModel(
        countryCode: "+213",
        countryName: "Algeria",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/dza.png"),
    MobileNumberCodeModel(
        countryCode: "+1-684",
        countryName: "American Samoa",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/asm.png"),
    MobileNumberCodeModel(
        countryCode: "+66",
        countryName: "Thailand",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/tha.png"),
    MobileNumberCodeModel(
        countryCode: "+376",
        countryName: "Andorra",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/and.png"),
    MobileNumberCodeModel(
        countryCode: "+244",
        countryName: "Angola",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/ago.png"),
    MobileNumberCodeModel(
        countryCode: "+1-264",
        countryName: "Anguilla",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/aia.png"),
    MobileNumberCodeModel(
        countryCode: "+672",
        countryName: "Antarctica",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/ata.png"),
    MobileNumberCodeModel(
        countryCode: "+1-268",
        countryName: "Antigua and Barbuda",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/atg.png"),
    MobileNumberCodeModel(
        countryCode: "+54",
        countryName: "Argentina",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/arg.png"),
    MobileNumberCodeModel(
        countryCode: "+374",
        countryName: "Armenia",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/arm.png"),
    MobileNumberCodeModel(
        countryCode: "+297",
        countryName: "Aruba",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/abw.png"),
    MobileNumberCodeModel(
        countryCode: "+61",
        countryName: "Australia",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/aus.png"),
    MobileNumberCodeModel(
        countryCode: "+43",
        countryName: "Austria",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/aut.png"),
    MobileNumberCodeModel(
        countryCode: "+994",
        countryName: "Azerbaijan",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/aze.png"),
    MobileNumberCodeModel(
        countryCode: "+1-242",
        countryName: "Bahamas",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/bhs.png"),
    MobileNumberCodeModel(
        countryCode: "+973",
        countryName: "Bahrain",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/bhr.png"),
    MobileNumberCodeModel(
        countryCode: "+880",
        countryName: "Bangladesh",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/bgd.png"),
    MobileNumberCodeModel(
        countryCode: "+1-246",
        countryName: "Barbados",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/brb.png"),
    MobileNumberCodeModel(
        countryCode: "+375",
        countryName: "Belarus",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/blr.png"),
    MobileNumberCodeModel(
        countryCode: "+32",
        countryName: "Belgium",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/bel.png"),
    MobileNumberCodeModel(
        countryCode: "+501",
        countryName: "Belize",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/blz.png"),
    MobileNumberCodeModel(
        countryCode: "+229",
        countryName: "Benin",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/ben.png"),
    MobileNumberCodeModel(
        countryCode: "+1-441",
        countryName: "Bermuda",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/bmu.png"),
    MobileNumberCodeModel(
        countryCode: "+975",
        countryName: "Bhutan",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/btn.png"),
    MobileNumberCodeModel(
        countryCode: "+591",
        countryName: "Bolivia",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/bol.png"),
    MobileNumberCodeModel(
        countryCode: "+387",
        countryName: "Bosnia and Herzegovina",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/bih.png"),
    MobileNumberCodeModel(
        countryCode: "+267",
        countryName: "Botswana",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/bwa.png"),
    MobileNumberCodeModel(
        countryCode: "+55",
        countryName: "Brazil",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/bra.png"),
    MobileNumberCodeModel(
        countryCode: "+246",
        countryName: "British Indian Ocean Territory",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/iot.png"),
    MobileNumberCodeModel(
        countryCode: "+1-284",
        countryName: "British Indian Ocean Territory",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/vgb.png"),
    MobileNumberCodeModel(
        countryCode: "+673",
        countryName: "Brunei",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/brn.png"),
    MobileNumberCodeModel(
        countryCode: "+359",
        countryName: "Bulgaria",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/bgr.png"),
    MobileNumberCodeModel(
        countryCode: "+226",
        countryName: "Burkina Faso",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/bfa.png"),
    MobileNumberCodeModel(
        countryCode: "+257",
        countryName: "Burundi",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/bdi.png"),
    MobileNumberCodeModel(
        countryCode: "+855",
        countryName: "Cambodia",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/khm.png"),
    MobileNumberCodeModel(
        countryCode: "+237",
        countryName: "Cameroon",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/cmr.png"),
    MobileNumberCodeModel(
        countryCode: "+1",
        countryName: "Canada",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/can.png"),
    MobileNumberCodeModel(
        countryCode: "+238",
        countryName: "Cape Verde",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/cpv.png"),
    MobileNumberCodeModel(
        countryCode: "+1-345",
        countryName: "Cayman Islands",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/cym.png"),
    MobileNumberCodeModel(
        countryCode: "+236",
        countryName: "Central African Republic",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/caf.png"),
    MobileNumberCodeModel(
        countryCode: "+235",
        countryName: "Chad",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/tcd.png"),
    MobileNumberCodeModel(
        countryCode: "+56",
        countryName: "Chile",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/chl.png"),
    MobileNumberCodeModel(
        countryCode: "+86",
        countryName: "China",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/chn.png"),
    MobileNumberCodeModel(
        countryCode: "+61",
        countryName: "Christmas Island",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/cxr.png"),
    MobileNumberCodeModel(
        countryCode: "+57",
        countryName: "Colombia",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/col.png"),
    MobileNumberCodeModel(
        countryCode: "+269",
        countryName: "Comoros",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/com.png"),
    MobileNumberCodeModel(
        countryCode: "+682",
        countryName: "Cook Islands",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/cok.png"),
    MobileNumberCodeModel(
        countryCode: "+506",
        countryName: "Costa Rica",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/cri.png"),
    MobileNumberCodeModel(
        countryCode: "+385",
        countryName: "Croatia",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/hrv.png"),
    MobileNumberCodeModel(
        countryCode: "+53",
        countryName: "Cuba",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/cub.png"),
    MobileNumberCodeModel(
        countryCode: "+599",
        countryName: "Curacao",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/cuw.png"),
    MobileNumberCodeModel(
        countryCode: "+357",
        countryName: "Cyprus",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/cyp.png"),
    MobileNumberCodeModel(
        countryCode: "+420",
        countryName: "Czech Republic",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/cze.png"),
    MobileNumberCodeModel(
        countryCode: "+243",
        countryName: "Democratic Republic of the Congo",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/cod.png"),
    MobileNumberCodeModel(
        countryCode: "+45",
        countryName: "Denmark",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/dnk.png"),
    MobileNumberCodeModel(
        countryCode: "+253",
        countryName: "Djibouti",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/dji.png"),
    MobileNumberCodeModel(
        countryCode: "+1-767",
        countryName: "Dominica",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/dma.png"),
    MobileNumberCodeModel(
        countryCode: "+1-809",
        countryName: "Dominican Republic",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/dom.png"),
    MobileNumberCodeModel(
        countryCode: "+1-829",
        countryName: "Dominican Republic",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/dom.png"),
    MobileNumberCodeModel(
        countryCode: "+1-849",
        countryName: "Dominican Republic",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/dom.png"),
    MobileNumberCodeModel(
        countryCode: "+670",
        countryName: "East Timor",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/tls.png"),
    MobileNumberCodeModel(
        countryCode: "+593",
        countryName: "Ecuador",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/ecu.png"),
    MobileNumberCodeModel(
        countryCode: "+20",
        countryName: "Egypt",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/egy.png"),
    MobileNumberCodeModel(
        countryCode: "+503",
        countryName: "El Salvador",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/slv.png"),
    MobileNumberCodeModel(
        countryCode: "+240",
        countryName: "Equatorial Guinea",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/gnq.png"),
    MobileNumberCodeModel(
        countryCode: "+291",
        countryName: "Eritrea",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/eri.png"),
    MobileNumberCodeModel(
        countryCode: "+372",
        countryName: "Estonia",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/est.png"),
    MobileNumberCodeModel(
        countryCode: "+251",
        countryName: "Ethiopia",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/eth.png"),
    MobileNumberCodeModel(
        countryCode: "+500",
        countryName: "Falkland Islands",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/flk.png"),
    MobileNumberCodeModel(
        countryCode: "+298",
        countryName: "Faroe Islands",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/fro.png"),
    MobileNumberCodeModel(
        countryCode: "+679",
        countryName: "Fiji",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/fji.png"),
    MobileNumberCodeModel(
        countryCode: "+358",
        countryName: "Finland",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/fin.png"),
    MobileNumberCodeModel(
        countryCode: "+33",
        countryName: "France",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/fra.png"),
    MobileNumberCodeModel(
        countryCode: "+689",
        countryName: "French Polynesia",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/pyf.png"),
    MobileNumberCodeModel(
        countryCode: "+241",
        countryName: "Gabon",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/gab.png"),
    MobileNumberCodeModel(
        countryCode: "+220",
        countryName: "Gambia",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/gmb.png"),
    MobileNumberCodeModel(
        countryCode: "+995",
        countryName: "Georgia",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/geo.png"),
    MobileNumberCodeModel(
        countryCode: "+49",
        countryName: "Germany",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/deu.png"),
    MobileNumberCodeModel(
        countryCode: "+233",
        countryName: "Ghana",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/gha.png"),
    MobileNumberCodeModel(
        countryCode: "+350",
        countryName: "Gibraltar",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/gib.png"),
    MobileNumberCodeModel(
        countryCode: "+30",
        countryName: "Greece",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/grc.png"),
    MobileNumberCodeModel(
        countryCode: "+299",
        countryName: "Greenland",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/grl.png"),
    MobileNumberCodeModel(
        countryCode: "+1-473",
        countryName: "Grenada",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/grd.png"),
    MobileNumberCodeModel(
        countryCode: "+1-671",
        countryName: "Guam",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/gum.png"),
    MobileNumberCodeModel(
        countryCode: "+502",
        countryName: "Guatemala",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/gtm.png"),
    MobileNumberCodeModel(
        countryCode: "+44-1481",
        countryName: "Guernsey",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/ggy.png"),
    MobileNumberCodeModel(
        countryCode: "+224",
        countryName: "Guinea",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/gin.png"),
    MobileNumberCodeModel(
        countryCode: "+245",
        countryName: "Guinea-Bissau",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/gnb.png"),
    MobileNumberCodeModel(
        countryCode: "+592",
        countryName: "Guyana",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/guy.png"),
    MobileNumberCodeModel(
        countryCode: "+509",
        countryName: "Haiti",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/hti.png"),
    MobileNumberCodeModel(
        countryCode: "+504",
        countryName: "Honduras",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/hnd.png"),
    MobileNumberCodeModel(
        countryCode: "+852",
        countryName: "Hong Kong",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/hkg.png"),
    MobileNumberCodeModel(
        countryCode: "+36",
        countryName: "Hungary",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/hku.png"),
    MobileNumberCodeModel(
        countryCode: "+354",
        countryName: "Iceland",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/isl.png"),
    MobileNumberCodeModel(
        countryCode: "+91",
        countryName: "India",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/ind.png"),
    MobileNumberCodeModel(
        countryCode: "+62",
        countryName: "Indonesia",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/idn.png"),
    MobileNumberCodeModel(
        countryCode: "+98",
        countryName: "Iran",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/irn.png"),
    MobileNumberCodeModel(
        countryCode: "+964",
        countryName: "Iraq",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/irq.png"),
    MobileNumberCodeModel(
        countryCode: "+353",
        countryName: "Ireland",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/irl.png"),
    MobileNumberCodeModel(
        countryCode: "+44-1624",
        countryName: "Isle of Man",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/imn.png"),
    MobileNumberCodeModel(
        countryCode: "+972",
        countryName: "Israel",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/isr.png"),
    MobileNumberCodeModel(
        countryCode: "+39",
        countryName: "Italy",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/ita.png"),
    MobileNumberCodeModel(
        countryCode: "+225",
        countryName: "Ivory Coast",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/civ.png"),
    MobileNumberCodeModel(
        countryCode: "+1-876",
        countryName: "Jamaica",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/jam.png"),
    MobileNumberCodeModel(
        countryCode: "+81",
        countryName: "Japan",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/jpn.png"),
    MobileNumberCodeModel(
        countryCode: "+44-1534",
        countryName: "Jersey",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/jey.png"),
    MobileNumberCodeModel(
        countryCode: "+962",
        countryName: "Jordan",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/jor.png"),
    MobileNumberCodeModel(
        countryCode: "+7",
        countryName: "Kazakhstan",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/kaz.png"),
    MobileNumberCodeModel(
        countryCode: "+254",
        countryName: "Kenya",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/ken.png"),
    MobileNumberCodeModel(
        countryCode: "+686",
        countryName: "Kiribati",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/kir.png"),
    MobileNumberCodeModel(
        countryCode: "+383",
        countryName: "Kosovo",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/kos.png"),
    MobileNumberCodeModel(
        countryCode: "+965",
        countryName: "Kuwait",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/kwt.png"),
    MobileNumberCodeModel(
        countryCode: "+996",
        countryName: "Kyrgyzstan",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/kgz.png"),
    MobileNumberCodeModel(
        countryCode: "+856",
        countryName: "Laos",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/lao.png"),
    MobileNumberCodeModel(
        countryCode: "+371",
        countryName: "Latvia",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/lva.png"),
    MobileNumberCodeModel(
        countryCode: "+961",
        countryName: "Lebanon",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/lbn.png"),
    MobileNumberCodeModel(
        countryCode: "+266",
        countryName: "Lesotho",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/lso.png"),
    MobileNumberCodeModel(
        countryCode: "+231",
        countryName: "Liberia",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/lbr.png"),
    MobileNumberCodeModel(
        countryCode: "+231",
        countryName: "Libya",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/lby.png"),
    MobileNumberCodeModel(
        countryCode: "+423",
        countryName: "Liechtenstein",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/lie.png"),
    MobileNumberCodeModel(
        countryCode: "+370",
        countryName: "Lithuania",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/ltu.png"),
    MobileNumberCodeModel(
        countryCode: "+352",
        countryName: "Luxembourg",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/lux.png"),
    MobileNumberCodeModel(
        countryCode: "+853",
        countryName: "Macau",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/mac.png"),
    MobileNumberCodeModel(
        countryCode: "+389",
        countryName: "Macedonia",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/mkd.png"),
    MobileNumberCodeModel(
        countryCode: "+261",
        countryName: "Madagascar",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/mdg.png"),
    MobileNumberCodeModel(
        countryCode: "+265",
        countryName: "Malawi",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/mwi.png"),
    MobileNumberCodeModel(
        countryCode: "+60",
        countryName: "Malaysia",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/mys.png"),
    MobileNumberCodeModel(
        countryCode: "+960",
        countryName: "Maldives",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/mdv.png"),
    MobileNumberCodeModel(
        countryCode: "+223",
        countryName: "Mali",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/mli.png"),
    MobileNumberCodeModel(
        countryCode: "+356",
        countryName: "Malta",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/mlt.png"),
    MobileNumberCodeModel(
        countryCode: "+692",
        countryName: "Marshall Islands",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/mhl.png"),
    MobileNumberCodeModel(
        countryCode: "+222",
        countryName: "Mauritania",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/mrt.png"),
    MobileNumberCodeModel(
        countryCode: "+230",
        countryName: "Mauritius",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/mus.png"),
    MobileNumberCodeModel(
        countryCode: "+262",
        countryName: "Mayotte",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/myt.png"),
    MobileNumberCodeModel(
        countryCode: "+52",
        countryName: "Mexico",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/mex.png"),
    MobileNumberCodeModel(
        countryCode: "+691",
        countryName: "Micronesia",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/fsm.png"),
    MobileNumberCodeModel(
        countryCode: "+373",
        countryName: "Moldova",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/mda.png"),
    MobileNumberCodeModel(
        countryCode: "+377",
        countryName: "Monaco",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/mco.png"),
    MobileNumberCodeModel(
        countryCode: "+976",
        countryName: "Mongolia",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/mng.png"),
    MobileNumberCodeModel(
        countryCode: "+382",
        countryName: "Montenegro",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/mne.png"),
    MobileNumberCodeModel(
        countryCode: "+1-664",
        countryName: "Montserrat",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/msr.png"),
    MobileNumberCodeModel(
        countryCode: "+212",
        countryName: "Morocco",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/mar.png"),
    MobileNumberCodeModel(
        countryCode: "+258",
        countryName: "Mozambique",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/moz.png"),
    MobileNumberCodeModel(
        countryCode: "+95",
        countryName: "Myanmar",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/mmr.png"),
    MobileNumberCodeModel(
        countryCode: "+264",
        countryName: "Namibia",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/nam.png"),
    MobileNumberCodeModel(
        countryCode: "+674",
        countryName: "Nauru",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/nru.png"),
    MobileNumberCodeModel(
        countryCode: "+977",
        countryName: "Nepal",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/npl.png"),
    MobileNumberCodeModel(
        countryCode: "+31",
        countryName: "Netherlands",
        countryFlagAssetPath: "lib/ZL_register/assets/images/flags1/nld.png"),
  ];

  void _registerUser() async {
    SignupRestApiService()
        .getRegisteredUser(RegisterUserRequest(
      emailId: emailController.text,
      mobileNo:
          "${selectedMobileNumberCode?.countryCode}-${mobilenoController.text}",
      // mobilenoController.text,
      firstName: firstNameController.text,
      lastName: lastNameController.text,
      password: passwordController.text,
      confirmPassword: confirmpasswordController.text,
    ))
        .then((res) {
      showCustomAlertDialogFromHelper(context, res!.message.toString(), () {
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => LoginPage()));
      });
    }).catchError((err) {
      restApiErrorDialog(context, error: err, apiState: _apiStateProvider!);
    });
  }

  Widget formFieldMaker({
    String? Function(String?)? validator,
    String? label,
    required bool isHidden,
    required Widget icon,
    required void Function()? onPressed,
    required TextEditingController controllerName,
    required IconData iconName,
    required String validatorName,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    AutovalidateMode? autovalidateMode,
    String? hintText,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.transparent.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      child: TextFormField(
        inputFormatters: inputFormatters,
        autofocus: false,
        obscureText: isHidden,
        keyboardType: keyboardType,
        style: const TextStyle(color: Colors.white),
        cursorColor: Colors.white,
        controller: controllerName,
        autovalidateMode: autovalidateMode,
        decoration: InputDecoration(
          errorStyle: TextStyle(color: Colors.yellow, fontSize: 18),
          suffixIconColor: Colors.white,
          errorMaxLines: 3,
          suffixIcon: IconButton(
            onPressed: onPressed,
            icon: icon,
          ),
          prefixIcon: Padding(
            padding: const EdgeInsets.all(17),
            child: Icon(iconName, color: Colors.white),
          ),
          focusColor: Colors.white,
          labelStyle: const TextStyle(
            color: Colors.white,
          ),
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.white,
              width: 1,
            ),
          ),
          errorBorder: const OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.red,
              width: 1,
            ),
          ),
          focusedErrorBorder: const OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.red,
              width: 1,
            ),
          ),
          border: const OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.red,
              width: 1,
            ),
          ),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.white,
              width: 1,
            ),
          ),
          labelText: label,
          hintText: hintText,
          hintStyle: const TextStyle(
            color: Colors.white,
          ),
        ),
        validator: validator,
      ),
    );
  }

  Widget formUI() {
    return Column(
      children: [
        formFieldMaker(
          inputFormatters: <TextInputFormatter>[
            FilteringTextInputFormatter.allow(RegExp("[a-zA-Z]")),
          ],
          isHidden: _isObscure1,
          icon: const SizedBox(),
          autovalidateMode: AutovalidateMode.onUserInteraction,
          onPressed: () {},
          label: 'First Name',
          hintText: "Enter your first name",
          keyboardType: TextInputType.name,
          validator: (value) {
            if (value!.isEmpty) {
              return "* Required";
            } else if (value.length < 3) {
              return "first name should be atleast 3 characters";
            } else if (RegExp('[0-9]').hasMatch(value) || !isAlpha(value)) {
              return "No number or Special character allowed";
            } else if (value.length > 15) {
              return "first name should not be greater than 15 characters";
            } else {
              return null;
            }
          },
          controllerName: firstNameController,
          iconName: Icons.person_outline,
          validatorName: 'name',
        ),
        formFieldMaker(
          inputFormatters: <TextInputFormatter>[
            FilteringTextInputFormatter.allow(RegExp("[a-zA-Z]")),
          ],
          isHidden: _isObscure1,
          icon: const SizedBox(),
          autovalidateMode: AutovalidateMode.onUserInteraction,
          onPressed: () {},
          label: 'Last Name',
          hintText: "Enter your last name",
          keyboardType: TextInputType.name,
          validator: (value1) {
            if (value1!.isEmpty) {
              return "* Required";
            } else if (value1.length < 3) {
              return "last name should be atleast 3 characters";
            } else if (value1.contains(" ")) {
              return "Space is not allowed in password";
            } else if (RegExp('[0-9]').hasMatch(value1) || !isAlpha(value1)) {
              return "No number or Special character allowed";
            } else if (value1.length > 15) {
              return "last name should not be greater than 15 characters";
            } else {
              return null;
            }
          },
          controllerName: lastNameController,
          iconName: Icons.person_outline,
          validatorName: 'name',
        ),
        formFieldMaker(
          isHidden: _isObscure1,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          icon: const SizedBox(),
          onPressed: () {},
          label: 'Email',
          hintText: "Enter your email address",
          keyboardType: TextInputType.emailAddress,
          validator: (value2) {
            if (value2!.isEmpty) {
              return "* Required";
            } else if (value2.contains(" ")) {
              return "Space is not allowed in password";
            } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                .hasMatch(value2)) {
              return "Enter valid Email Address";
            } else {
              return null;
            }
          },
          controllerName: emailController,
          iconName: FontAwesomeIcons.envelope,
          validatorName: 'email',
        ),
        formFieldMaker(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          onPressed: () {
            setState(
              () {
                _isObscure = !_isObscure;
              },
            );
          },
          icon: Icon(
            _isObscure ? Icons.visibility : Icons.visibility_off,
          ),
          label: 'Password',
          hintText: "Enter your password",
          keyboardType: TextInputType.text,
          validator: (value3) {
            if (value3!.isEmpty) {
              return "* Required";
            } else if (value3.contains(" ")) {
              return "Space is not allowed in password";
            } else if (value3.length < 8) {
              return "Password should be atleast 8 characters";
            } else if (!RegExp(r'[A-Z]').hasMatch(value3)) {
              return "Password should contain at least one upper case letter.";
            } else if (!RegExp(r'[a-z]').hasMatch(value3)) {
              return "Password should contain at least one lower case letter.";
            } else if (!RegExp(r'\d').hasMatch(value3)) {
              return "Password should contain at least one number.";
            } else if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value3)) {
              return "Password should contain at least one special character.";
            } else {
              return null;
            }
          },
          isHidden: _isObscure,
          controllerName: passwordController,
          iconName: Icons.lock_outline,
          validatorName: 'password',
        ),
        formFieldMaker(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          onPressed: () {
            setState(
              () {
                _isObscure2 = !_isObscure2;
              },
            );
          },
          icon: Icon(
            _isObscure2 ? Icons.visibility : Icons.visibility_off,
          ),
          label: 'Confirm Password',
          hintText: "Enter your password",
          isHidden: _isObscure2,
          keyboardType: TextInputType.text,
          validator: (value4) {
            if (value4!.isEmpty) {
              return "* Required";
            } else if (value4.contains(" ")) {
              return "Space is not allowed in password";
            } else if (value4.length < 8) {
              return "Password should be atleast 8 characters";
            } else if (!RegExp(r'[A-Z]').hasMatch(value4)) {
              return "Password should contain at least one upper case letter.";
            } else if (!RegExp(r'[a-z]').hasMatch(value4)) {
              return "Password should contain at least one lower case letter.";
            } else if (!RegExp(r'\d').hasMatch(value4)) {
              return "Password should contain at least one number.";
            } else if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value4)) {
              return "Password should contain at least one special character.";
            } else if (confirmpasswordController.text !=
                passwordController.text) {
              return "Password Missmatch";
            } else {
              return null;
            }
          },
          controllerName: confirmpasswordController,
          iconName: Icons.lock_outline,
          validatorName: 'password',
        ),
        const SizedBox(
          height: 5,
        ),
        MobileNumberCodeDropDown(
          selectedValue: selectedMobileNumberCode,
          options: mobileNumberCodes,
          onChanged: (p0) {
            setState(() {
              selectedMobileNumberCode = p0;
            });
          },
          hintText: "Select Country Code",
        ),
        const SizedBox(
          height: 5,
        ),
        formFieldMaker(
          inputFormatters: <TextInputFormatter>[
            FilteringTextInputFormatter.allow(RegExp("[0-9]")),
          ],
          autovalidateMode: AutovalidateMode.onUserInteraction,
          isHidden: _isObscure1,
          icon: const SizedBox(),
          onPressed: () {},
          label: 'Mobile No.',
          hintText: "Enter your mobile number",
          keyboardType: TextInputType.number,
          validator: (value5) {
            if (value5!.isEmpty) {
              return "* Required";
            } else if (value5.length < 10) {
              return "Mobile number cannot be less than 9 characters";
            } else if (value5.contains(" ")) {
              return "Space is not allowed in password";
            } else if (value5.length > 10) {
              return "Mobile number cannot be greater than 11 characters";
            } else {
              return null;
            }
          },
          controllerName: mobilenoController,
          iconName: Icons.call,
          validatorName: 'password',
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF15181F),
        centerTitle: true,
        title: SizedBox(
          height: 40,
          width: 40,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: Image.asset(
              "lib/global/assets/logos/dozendiamond_logo.jpeg",
              fit: BoxFit.fill,
            ),
          ),
        ),
      ),
      backgroundColor: const Color(0xFF15181F),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 30,
                ),
                const Text(
                  'Sign Up',
                  style: kHeadingbig,
                ),
                const SizedBox(
                  height: 10,
                ),
                const Text(
                  "Create an account now and start trading with us.",
                  style: kBodyTextbig,
                ),
                const SizedBox(
                  height: 20,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        Form(key: _formkey, child: formUI()),
                      ],
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    const Center(
                      child: Text(
                        "By signing up, you agree to our ",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Center(
                          child: Text(
                            "Terms of use ",
                            style: TextStyle(
                                color: Color(0xFF0099CC), fontSize: 16),
                          ),
                        ),
                        Center(
                          child: Text(
                            "and",
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ),
                        Center(
                          child: Text(
                            " Privacy and policy",
                            style: TextStyle(
                                color: Color(0xFF0099CC), fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                          if (_formkey.currentState?.validate() == true ||
                              selectedMobileNumberCode != null) {
                            if (selectedMobileNumberCode == null) {
                              showCustomAlertDialogFromHelper(
                                  context, "Please select country code");
                            } else {
                              _registerUser();
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          // backgroundColor: const Color(0xFF0099CC),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 100,
                            vertical: 0,
                          ),
                        ),
                        child: const Text(
                          style: TextStyle(
                            fontSize: 20,
                          ),
                          'SIGN UP',
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    const Center(
                      child: Text(
                        " Already have an account? ",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                    Center(
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context)
                              .pushReplacement(MaterialPageRoute(
                            builder: (context) {
                              return const LoginPage();
                            },
                          ));
                        },
                        child: const Text(
                          "Sign In",
                          style: TextStyle(
                            color: Color(0xFF0099CC),
                            decoration: TextDecoration.underline,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
