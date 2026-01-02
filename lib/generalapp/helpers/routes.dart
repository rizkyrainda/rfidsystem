import 'package:get/get.dart';
import 'package:ultimate_bundle/generalapp/helpers/constants.dart';
import 'package:ultimate_bundle/generalapp/pages/home/home_page.dart';
import 'package:ultimate_bundle/generalapp/pages/home/screens/outstanding_order_detail.dart';
import 'package:ultimate_bundle/generalapp/pages/home/screens/pairing_form.dart';
import 'package:ultimate_bundle/generalapp/pages/setting/screens/setting_rfid_tag.dart';
import 'package:ultimate_bundle/generalapp/pages/setting/setting_page.dart';
import 'package:ultimate_bundle/generalapp/pages/sign_in/sign_in_page.dart';
import 'package:ultimate_bundle/generalapp/pages/home/screens/outstanding_order_print_screen.dart';

List<GetPage> allRoutes = [
  // Core
  GetPage<dynamic>(
    name: UIRoutes.setting,
    page: () => SettingsScreen(),
  ),
  GetPage<dynamic>(
    name: UIRoutes.signIn,
    page: () => const SignInScreen(),
  ),
  GetPage<dynamic>(
    name: UIRoutes.home,
    page: () => const HomeScreen(),
  ),
  GetPage<dynamic>(
    name: UIRoutes.outstanding_order_print,
    page: () => const OutstandingOrderPrintScreen(),
  ),
  GetPage<dynamic>(
    name: UIRoutes.setting_rfid_tag,
    page: () => const SettingRFIDTag(),
  ),

  GetPage<dynamic>(
    name: UIRoutes.pairing_form,
    page: () => const PairingForm(),
  ),

  GetPage<dynamic>(
    name: UIRoutes.outstanding_order_detail,
    page: () => const OutstandingOrderDetail(),
  ),
];
