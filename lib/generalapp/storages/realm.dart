import 'dart:io';
import 'package:realm/realm.dart';
import 'package:ultimate_bundle/generalapp/helpers/constants.dart';
import 'package:ultimate_bundle/generalapp/models.dart';

class Storage {
  //Basic App Settings
  static void configureBasicAppSettings() {
    var config = Configuration.local([BasicAppSettings.schema]);
    var realm = Realm(config);
    var initBasicAppSettings = BasicAppSettings(
      isDarkMode: false,
      isBypassPairingInHomeMode: false,
      isBypassPairingInSODetailMode: false,
      currentLanguage: "en",
      serverURL: AppInfo.appDefaultApi,
      printerMACAddr: AppInfo.appDefaultPrinterMacAddress,
    );
    realm.write(() {
      realm.add(initBasicAppSettings);
    });
  }

  static int checkBasicAppSettingsInit() {
    var config = Configuration.local([BasicAppSettings.schema]);
    var realm = Realm(config);
    var basicAppSettings = realm.all<BasicAppSettings>();
    return basicAppSettings.length;
  }

  static BasicAppSettings getBasicAppSettings() {
    var config = Configuration.local([BasicAppSettings.schema]);
    var realm = Realm(config);
    var basicAppSettings = realm.all<BasicAppSettings>();
    return basicAppSettings[0];
  }

  static BasicAppSettings setDefaultIsBypassPairingInHomeMode(
    bool defaultIsBypassPairingInHomeMode,
  ) {
    var config = Configuration.local([BasicAppSettings.schema]);
    var realm = Realm(config);
    var basicAppSettings = realm.all<BasicAppSettings>();
    realm.write(() {
      basicAppSettings[0].isBypassPairingInHomeMode = defaultIsBypassPairingInHomeMode;
    });
    return basicAppSettings[0];
  }

  static BasicAppSettings setDefaultIsBypassPairingInSODetailMode(
    bool defaultIsBypassPairingInSODetailMode,
  ) {
    var config = Configuration.local([BasicAppSettings.schema]);
    var realm = Realm(config);
    var basicAppSettings = realm.all<BasicAppSettings>();
    realm.write(() {
      basicAppSettings[0].isBypassPairingInSODetailMode = defaultIsBypassPairingInSODetailMode;
    });
    return basicAppSettings[0];
  }

  static BasicAppSettings setDefaultBasicAppSettingsServerURL(
    String defaultServerURLValue,
  ) {
    var config = Configuration.local([BasicAppSettings.schema]);
    var realm = Realm(config);
    var basicAppSettings = realm.all<BasicAppSettings>();
    realm.write(() {
      basicAppSettings[0].serverURL = defaultServerURLValue;
    });
    return basicAppSettings[0];
  }

  static BasicAppSettings setDefaultBasicAppSettingsPrinterMacAddr(
    String defaultPrinterMacAddrValue,
  ) {
    var config = Configuration.local([BasicAppSettings.schema]);
    var realm = Realm(config);
    var basicAppSettings = realm.all<BasicAppSettings>();
    realm.write(() {
      basicAppSettings[0].printerMACAddr = defaultPrinterMacAddrValue;
    });
    return basicAppSettings[0];
  }

  static BasicAppSettings setDefaultBasicAppSettingsLanguage(
    String? defaultLanguage,
  ) {
    var config = Configuration.local([BasicAppSettings.schema]);
    var realm = Realm(config);
    var basicAppSettings = realm.all<BasicAppSettings>();
    realm.write(() {
      basicAppSettings[0].currentLanguage = defaultLanguage;
    });
    return basicAppSettings[0];
  }

  static BasicAppSettings setDefaultBasicAppSettingsIsDarkMode(
    bool defaultIsDarkMode,
  ) {
    var config = Configuration.local([BasicAppSettings.schema]);
    var realm = Realm(config);
    var basicAppSettings = realm.all<BasicAppSettings>();
    realm.write(() {
      basicAppSettings[0].isDarkMode = defaultIsDarkMode;
    });
    return basicAppSettings[0];
  }

  //Auth / Login Info
  static int checkAccountInfo() {
    var config = Configuration.local([AccountInfo.schema]);
    var realm = Realm(config);
    var basicAccountInfo = realm.all<AccountInfo>();
    return basicAccountInfo.length;
  }

  static int checkAccountInfoLocation() {
    var config = Configuration.local([AccountInfoLocation.schema]);
    var realm = Realm(config);
    var basicAccountInfoLocation = realm.all<AccountInfoLocation>();
    return basicAccountInfoLocation.length;
  }

  static AccountInfo? getAccountInfo() {
    var config = Configuration.local([AccountInfo.schema]);
    var realm = Realm(config);
    final accountInfo = realm.all<AccountInfo>();
    if (accountInfo.length == 0) {
      return null;
    }
    return accountInfo[0];
  }

  static List<dynamic>? getAccountInfoLocation() {
    var config = Configuration.local([AccountInfoLocation.schema]);
    var realm = Realm(config);
    final accountInfoLocation = realm.all<AccountInfoLocation>().toList();
    if (accountInfoLocation.length == 0) {
      return null;
    }
    return accountInfoLocation;
  }

  static void saveAccountInfo(
    String username,
    String npk,
    List<dynamic> role,
    String token,
    String refreshToken,
    String? apikey,
  ) {
    var config = Configuration.local([AccountInfo.schema]);
    var realm = Realm(config);
    var initAccountInfo = AccountInfo(
      username: username,
      npk: npk,
      role: role.cast<String>() as List<String>,
      token: token,
      refreshToken: refreshToken,
      apikey: apikey,
    );
    realm.write(() {
      realm.add(initAccountInfo);
    });
  }

  static void saveAccountInfoLocation(
    String location_no,
  ) {
    var config = Configuration.local([AccountInfoLocation.schema]);
    var realm = Realm(config);
    var initAccountInfoLocation = AccountInfoLocation(
      location_no: location_no,
    );
    realm.write(() {
      realm.add(initAccountInfoLocation);
    });
  }

  static void destroyAccountInfo() {
    var config = Configuration.local([AccountInfo.schema]);
    var realm = Realm(config);
    final accountInfo = realm.all<AccountInfo>();
    if (accountInfo.length > 0) {
      realm.write(() {
        realm.delete(accountInfo[0]);
      });
    }
  }

  static void destroyAccountInfoLocation() {
    var config = Configuration.local([AccountInfoLocation.schema]);
    var realm = Realm(config);
    final accountInfoLocation = realm.all<AccountInfoLocation>();
    if (accountInfoLocation.length > 0) {
      realm.write(() {
        realm.deleteMany(accountInfoLocation);
      });
    }
  }

  //Barcode Id for Pairing
  static int checkBarcodeIds() {
    var config = Configuration.local([BarcodeIds.schema]);
    var realm = Realm(config);
    var basicBarcodeIds = realm.all<BarcodeIds>();
    return basicBarcodeIds.length;
  }

  static bool checkBarcodeIdsByBIds(String bIds, String bIds2) {
    var config = Configuration.local([BarcodeIds.schema]);
    var realm = Realm(config);
    var basicBarcodeIds = realm.all<BarcodeIds>().where((element) => element.barcode_id==bIds);
    var check=false;
    if(basicBarcodeIds.length != 0){
      if(bIds == bIds2){
        check=true;
      }else{
        check=false;
      }
    }
    return check;
  }

  static List<dynamic>? getBarcodeIds() {
    var config = Configuration.local([BarcodeIds.schema]);
    var realm = Realm(config);
    final BarcodeIdsVars = realm.all<BarcodeIds>().toList();
    if (BarcodeIdsVars.length == 0) {
      return null;
    }
    return BarcodeIdsVars;
  }

  static void saveBarcodeIds(
    String barcode_id,
  ) {
    var config = Configuration.local([BarcodeIds.schema]);
    var realm = Realm(config);
    var initBarcodeIds = BarcodeIds(
      barcode_id: barcode_id,
    );
    var basicBarcodeIds = realm.all<BarcodeIds>().where((element) => element.barcode_id == barcode_id);
    if(basicBarcodeIds.length == 0){
      realm.write(() {
        realm.add(initBarcodeIds);
      });
    }
  }

  static void destroyBarcodeIds() {
    var config = Configuration.local([BarcodeIds.schema]);
    var realm = Realm(config);
    final BarcodeIdsVars = realm.all<BarcodeIds>();
    if (BarcodeIdsVars.length > 0) {
      realm.write(() {
        realm.deleteMany(BarcodeIdsVars);
      });
    }
  }

  static void removeBarcodeIds(int indexBIds) {
    var config = Configuration.local([BarcodeIds.schema]);
    var realm = Realm(config);
    final BarcodeIdsVars = realm.all<BarcodeIds>();
    if (BarcodeIdsVars.length > 0) {
      realm.write(() {
        realm.delete(BarcodeIdsVars[indexBIds]);
      });
    }
  }

}
