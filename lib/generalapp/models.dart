import 'package:realm/realm.dart';
import 'package:ultimate_bundle/generalapp/helpers/constants.dart';

part 'models.g.dart';

//Storage Models
@RealmModel()
class _BasicAppSettings {
  bool isDarkMode = false;
  bool isBypassPairingInHomeMode = false;
  bool isBypassPairingInSODetailMode = false;
  String? currentLanguage;
  String serverURL = AppInfo.appDefaultApi;
  String printerMACAddr = AppInfo.appDefaultPrinterMacAddress;
}

@RealmModel()
class _AccountInfo {
  String? username;
  String? npk;
  List<String> role = [];
  String? token;
  String? refreshToken;
  String? apikey;
}

@RealmModel()
class _AccountInfoLocation {
  String? location_no;
}

@RealmModel()
class _BarcodeIds {
  String? barcode_id;
}