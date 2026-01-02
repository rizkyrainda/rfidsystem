class AppInfo {
  static const String appname = "Hitachi RFID App";
  static const String appDefaultPrinterMacAddress ="D8:71:4D:F7:EB:3E";
  //static const String appDefaultApi = "https://rfidhitachi.solusikreatifanakindonesia.com/public/ifs10dev";
  static const String appDefaultApi = "http://webdev.idbm.co.id/ifs10dev";
}

class UIRoutes {
  static const String setting = '/generalapp_setting';
  static const String signIn = '/generalapp_signIn';
  static const String home = '/generalapp_home';
  static const String outstanding_order_detail = '/generalapp_outstandingorderdetail';
  static const String outstanding_order_print = '/generalapp_outstandingorderprint';
  static const String setting_rfid_tag = '/setting_rfid_tag';
  static const String pairing_form = '/pairing_form';
}

class Assets {
  static const String logoApp = 'assets/icons/app_icon/logo_general_app.png';
  static const String logoSpesificApp = 'assets/icons/app_icon/ic_launcher.png';
  static const String signIn = 'assets/images/sign_in_header.jpg';
  static const String bgMain = 'assets/images/bg-main.jpg';
}

class Const {
  static const double buttonRadius = 15;
  static const double margin = 18;
  static const double radius = 12;
  static const double space5 = 5;
  static const double space8 = 8;
  static const double space12 = 12;
  static const double space15 = 15;
  static const double space25 = 25;
  static const int splashDuration = 5000;
  static const double textFieldRadius = 15;
}
