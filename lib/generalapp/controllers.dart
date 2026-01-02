import 'dart:ui';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:realm/realm.dart';
import 'package:ultimate_bundle/providers/accountinfo_provider.dart';
import 'package:ultimate_bundle/providers/appsettinginfo_provider.dart';
import 'package:ultimate_bundle/providers/locale_provider.dart';
import 'package:ultimate_bundle/generalapp/helpers/constants.dart';
import 'package:ultimate_bundle/providers/theme_provider.dart';
import 'package:ultimate_bundle/generalapp/models.dart';
import 'package:ultimate_bundle/generalapp/storages/realm.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../l10n/generalapp_languages/l10n.dart';

class Controller extends GetxController {
  String serverURLState = AppInfo.appDefaultApi;
  String printerMACAddrState = AppInfo.appDefaultPrinterMacAddress;
  Locale currentLanguageState = L10n.all.first;
  bool isDarkModeState = false;
  bool isBypassPairingInHomeModeState = false;
  bool isBypassPairingInSODetailModeState = false;
  String usernameState = "";
  String npkState = "";
  String tokenState = "";
  String refreshTokenState = "";
  String apiKeyState = "";
  List<String> roleState = [];
  List<String> locationNoState = [];
  int selectedExpandTileState = 0;
  int selectedArrowExpandedExpandTileState = 0;

  Future<void> getPopupMessage(BuildContext context, String info, String message, void Function()? func) async {
    final theme = Theme.of(context);
    AwesomeDialog(
      context: context,
      dialogType: DialogType.info,
      headerAnimationLoop: false,
      animType: AnimType.bottomSlide,
      title: info,
      btnOkOnPress: func,
      body: Padding(
        padding: const EdgeInsets.only(
          top: 0.0,
          bottom: 10.0,
          left: 10.0,
          right: 10.0,
        ),
        child: Column(
          children: [
            Column(
              children: [
                Text(message)
              ],
            ),
          ],
        ),
      ),
      showCloseIcon: false,
    ).show();
  }

  Future<void> clearAccountData() async {
    Storage.destroyAccountInfo();
    Storage.destroyAccountInfoLocation();
    this.setUsernameState("");
    this.setNpkState("");
    this.setTokenState("");
    this.setRefreshTokenState("");
    this.setApiKeyState("");
    this.setRoleState([]);
    this.setLocationNoState([]);
  }

  Future<void> sameAccountInDifferenceDevicesValidation(BuildContext context) async {
    final theme = Theme.of(context);
    AwesomeDialog(
      context: context,
      autoDismiss: false,
      onDismissCallback: (type) async {},
      dialogType: DialogType.warning,
      headerAnimationLoop: false,
      animType: AnimType.bottomSlide,
      title: AppLocalizations.of(context)!.same_acc_diff_device_title,
      titleTextStyle: theme.textTheme.headline1,
      desc: AppLocalizations.of(context)!.same_acc_diff_device_desc,
      showCloseIcon: false,
      btnOkText: AppLocalizations.of(context)!.ok,
      btnOkOnPress: () async {
        await this.clearAccountData();
        Get.toNamed<dynamic>(UIRoutes.signIn);
      },
    ).show();
  }

  Future<void> signOut(BuildContext context) async {
    final theme = Theme.of(context);
    AwesomeDialog(
      context: context,
      autoDismiss: false,
      onDismissCallback: (type) async {},
      dialogType: DialogType.warning,
      headerAnimationLoop: false,
      animType: AnimType.bottomSlide,
      title: AppLocalizations.of(context)!.sign_out_confirmation,
      titleTextStyle: theme.textTheme.headline1,
      desc: AppLocalizations.of(context)!.sign_out_confirmation_desc,
      showCloseIcon: false,
      btnCancelText: AppLocalizations.of(context)!.cancel,
      btnCancelOnPress: () async {
        Navigator.pop(context);
      },
      btnOkText: AppLocalizations.of(context)!.ok,
      btnOkOnPress: () async {
        await this.clearAccountData();
        Get.toNamed<dynamic>(UIRoutes.signIn);
      },
    ).show();
  }

  void setExpandTilePropertiesState(int selectedExpandTileParam, int selectedArrowExpandedExpandTileParam) {
    selectedExpandTileState = selectedExpandTileParam;
    selectedArrowExpandedExpandTileState = selectedArrowExpandedExpandTileParam;
    update();
  }

  void setCurrentPrinterMACAddrState(String PrinterMACAddr) {
    printerMACAddrState = PrinterMACAddr;
    update();
  }

  void setCurrentServerURLState(String ServerURL) {
    serverURLState = ServerURL;
    update();
  }

  void setCurrentLanguageState(Locale currentLanguage) {
    currentLanguageState = currentLanguage;
    update();
  }

  void setCurrentIsDarkModeState(bool isDarkMode) {
    isDarkModeState = isDarkMode;
    update();
  }

  void setCurrentIsBypassPairingInHomeModeState(bool isBypassPairingInHomeMode) {
    isBypassPairingInHomeModeState = isBypassPairingInHomeMode;
    update();
  }

  void setCurrentIsBypassPairingInSODetailModeState(bool isBypassPairingInSODetailMode) {
    isBypassPairingInSODetailModeState = isBypassPairingInSODetailMode;
    update();
  }

  void setUsernameState(String username) {
    usernameState = username;
    update();
  }

  void setNpkState(String npk) {
    npkState = npk;
    update();
  }

  void setTokenState(String token) {
    tokenState = token;
    update();
  }

  void setRefreshTokenState(String refreshToken) {
    refreshTokenState = refreshToken;
    update();
  }

  void setApiKeyState(String apiKey) {
    apiKeyState = apiKey;
    update();
  }

  void setRoleState(List<dynamic> role) {
    roleState = role.cast<String>() as List<String>;
    update();
  }

  void setLocationNoState(List<String> location_no) {
    locationNoState = location_no;
    update();
  }

  void configureAccountInfo(AccountinfoProvider aiProv) {
    Future.delayed(Duration.zero, () async {
      AccountInfo? accountInfoData = Storage.getAccountInfo();
      List<dynamic>? accountInfoLocationData = Storage.getAccountInfoLocation();
      if (accountInfoData != null) {
        usernameState = accountInfoData.username!;
        aiProv.setUsername(usernameState);

        npkState = accountInfoData.npk!;
        aiProv.setNpk(npkState);

        tokenState = accountInfoData.token!;
        aiProv.setToken(tokenState);

        refreshTokenState = accountInfoData.refreshToken!;
        aiProv.setToken(refreshTokenState);

        apiKeyState = accountInfoData.apikey!;
        aiProv.setApiKey(apiKeyState);

        roleState = accountInfoData.role;
        aiProv.setRole(roleState);
      }

      if (accountInfoLocationData != null) {
        List<String> locno = [];
        accountInfoLocationData.forEach((element) {
          locno.add(element.location_no);
        });
        locationNoState = locno;
        aiProv.setLocationNo(locationNoState);
      }
    });
    update();
  }

  void configureServerURL(AppsettinginfoProvider asiProv) {
    Future.delayed(Duration.zero, () async {
      BasicAppSettings basicAppSettingsData = Storage.getBasicAppSettings();
      serverURLState = basicAppSettingsData.serverURL;
      printerMACAddrState = basicAppSettingsData.printerMACAddr;
      isBypassPairingInHomeModeState = basicAppSettingsData.isBypassPairingInHomeMode;
      isBypassPairingInSODetailModeState = basicAppSettingsData.isBypassPairingInSODetailMode;
      asiProv.setServerURL(serverURLState);
      asiProv.setPrinter(printerMACAddrState);
    });
    update();
  }

  void configureLanguage(LocaleProvider localeProv) {
    Future.delayed(Duration.zero, () async {
      BasicAppSettings basicAppSettingsData = Storage.getBasicAppSettings();
      switch (basicAppSettingsData.currentLanguage) {
        case 'vi_VN':
          currentLanguageState = L10n.all[3];
          break;
        case 'th_TH':
          currentLanguageState = L10n.all[2];
          break;
        case 'id_ID':
          currentLanguageState = L10n.all[1];
          break;
        default:
          currentLanguageState = L10n.all.first;
      }
      localeProv.setLocale(currentLanguageState);
    });
    update();
  }

  void configureThemeMode(ThemeProvider themeProv) {
    Future.delayed(Duration.zero, () async {
      BasicAppSettings basicAppSettingsData = Storage.getBasicAppSettings();
      isDarkModeState = basicAppSettingsData.isDarkMode;
      themeProv.changeTheme(isDarkModeState);
    });
    update();
  }

  String calculateSecondDifference(DateTime Time1InSec, DateTime Time2InSec) {
    var formatNumber = NumberFormat("0.0#", "en_US");
    var resultCount = Time2InSec.difference(Time1InSec);
    var inSeconds = formatNumber.format((resultCount.inMilliseconds / 1000));
    return inSeconds.toString().padLeft(2, '0');
  }

  String average(List<double> avgCollections) {
    var avgFinal = avgCollections.reduce((a, b) => a + b) / avgCollections.length;
    return avgFinal.toStringAsFixed(2).toString();
  }

  double sum(List<double> avgCollections) {
    var sumFinal = avgCollections.reduce((value, element) => value + element);
    return double.parse(sumFinal.toStringAsFixed(2));
  }

  String generateServerNameVars(
    String servername,
  ) {
    return "${servername.replaceAll("http", "").replaceAll("s://", "").replaceAll("://", "").replaceAll("/", "").replaceAll(".", "_").replaceAll("-", "_")}";
  }

  Future<void> execAsync(BuildContext context, Future<dynamic> func, String? text_message) async {
    await EasyLoading.show(status: AppLocalizations.of(context)!.loading);
    await func;
    await EasyLoading.dismiss();
    if(text_message!=null){
      await EasyLoading.showSuccess(text_message);
    }
  }
}
