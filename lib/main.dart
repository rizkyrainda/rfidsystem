import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_statusbarcolor_ns/flutter_statusbarcolor_ns.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:ultimate_bundle/generalapp/pages/setting/setting_page.dart';
import 'package:ultimate_bundle/providers/accountinfo_provider.dart';
import 'package:ultimate_bundle/providers/appsettinginfo_provider.dart';
import 'package:ultimate_bundle/generalapp/controllers.dart';
import 'package:ultimate_bundle/generalapp/helpers/constants.dart';
import 'package:ultimate_bundle/generalapp/helpers/routes.dart';
import 'package:ultimate_bundle/generalapp/helpers/themes.dart';
import 'package:ultimate_bundle/generalapp/helpers/colors.dart';
import 'package:ultimate_bundle/generalapp/pages/home/home_page.dart';
import 'package:ultimate_bundle/generalapp/pages/sign_in/sign_in_page.dart';
import 'package:ultimate_bundle/l10n/generalapp_languages/l10n.dart';
import 'package:ultimate_bundle/providers/locale_provider.dart';
import 'package:ultimate_bundle/providers/theme_provider.dart';
import 'package:splash_screen_view/SplashScreenView.dart';
import 'package:ultimate_bundle/generalapp/models.dart';
import 'package:ultimate_bundle/generalapp/storages/realm.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter/src/widgets/framework.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

void permissionRequest() async {
  Map<Permission, PermissionStatus> reqPermissions = await [
    Permission.phone,
  ].request();
}

void Init() async {
  final put_controller = Get.put(Controller());
  var basicAppSettings = Storage.getBasicAppSettings();
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);
  @override
  State<MyApp> createState() => _BuildMainState();
}

class _BuildMainState extends State<MyApp> {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    //check if already have basic app settings
    int checkBasicAppSettings = Storage.checkBasicAppSettingsInit();
    int checkAccountInfoStorage = Storage.checkAccountInfo();
    final put_controller = Get.put(Controller());
    bool isFirstInit = false;
    if (checkBasicAppSettings == 0) {
      Storage.configureBasicAppSettings();
    }
    if (isFirstInit == false) {
      setState(() {
        isFirstInit = true;
      });
      Init();
      permissionRequest();
    }
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => LocaleProvider()), ChangeNotifierProvider(create: (_) => ThemeProvider()), ChangeNotifierProvider(create: (_) => AppsettinginfoProvider()), ChangeNotifierProvider(create: (_) => AccountinfoProvider())],
      child: Consumer4<LocaleProvider, ThemeProvider, AppsettinginfoProvider, AccountinfoProvider>(
        builder: (context, localeProv, themeProv, asiProv, aiProv, snapshot) {
          put_controller.configureServerURL(asiProv);
          put_controller.configureThemeMode(themeProv);
          put_controller.configureLanguage(localeProv);
          put_controller.configureAccountInfo(aiProv);
          FlutterStatusbarcolor.setStatusBarColor((themeProv.isDarkTheme == true ? ColorLight.fontTitle : ColorDark.fontTitle));
          FlutterStatusbarcolor.setStatusBarWhiteForeground(themeProv.isDarkTheme);

          return GetMaterialApp(
            title: AppInfo.appname,
            debugShowCheckedModeBanner: false,
            theme: themeLight(context),
            darkTheme: themeDark(context),
            themeMode: (themeProv.isDarkTheme == true) ? ThemeMode.dark : ThemeMode.light,
            supportedLocales: L10n.all,
            getPages: allRoutes,
            locale: localeProv.locale,
            builder: EasyLoading.init(),
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              FormBuilderLocalizations.delegate,
            ],
            home: SplashScreenView(
              navigateRoute: (checkAccountInfoStorage != 0 ? const HomeScreen() : const SignInScreen()),
              duration: Const.splashDuration,
              imageSize: 60,
              imageSrc: Assets.logoApp,
              backgroundColor: (!themeProv.isDarkTheme ? ColorDark.fontTitle : ColorLight.fontTitle),
            ),
          );
        },
      ),
    );
  }
}
