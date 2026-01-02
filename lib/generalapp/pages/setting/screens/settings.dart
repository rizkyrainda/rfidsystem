part of '../setting_page.dart';

class SettingsScreen extends StatefulWidget {
  @override
  State<SettingsScreen> createState() => _SettingsState();
}

class _SettingsState extends State<SettingsScreen> {
  Map<String, String?> getParam = Get.parameters;
  var a = "";
  @override
  Widget build(BuildContext context) {
    FlutterStatusbarcolor.setStatusBarColor((find_controller.isDarkModeState ? ColorLight.fontTitle : ColorDark.fontTitle));
    return WillPopScope(
      onWillPop: () async {
        if(find_controller.usernameState == ""){
          Navigator.pop(context);
        }else{
          Get.offAndToNamed(UIRoutes.home);
        }
        return true;
      },
      child: Scaffold(
        appBar: CustomAppBar(
          context,
          enableLeading: true,
          leadingOntap:() {
            if(find_controller.usernameState == ""){
              Navigator.pop(context);
            }else{
              Get.offAndToNamed(UIRoutes.home);
            }
          },
          title: AppLocalizations.of(context)!.settings,
        ),
        body: ListView(
          children: const [
            _BuildGeneral(),
            SizedBox(height: Const.space25),
            _BuildLanguage(),
            SizedBox(height: Const.space25),
          ],
        ),
      ),
    );
  }
}

class _BuildGeneral extends StatefulWidget {
  const _BuildGeneral({Key? key}) : super(key: key);

  @override
  State<_BuildGeneral> createState() => __BuildGeneralState();
}

class __BuildGeneralState extends State<_BuildGeneral> {
  final _formKey = GlobalKey<FormBuilderState>();
  final put_controller = Get.put(Controller());
  final Controller find_controller = Get.find();

  Future<void> _setWebService() async {
    try {
      var check = await _authorizationSection();
      if (check) {
        showMaterialModalBottomSheet(
          context: context,
          builder: (context) => SingleChildScrollView(
            controller: ModalScrollController.of(context),
            child: Container(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  GFTypography(
                    text: "${AppLocalizations.of(context)!.set_web_services} , ${AppLocalizations.of(context)!.printer} & ${AppLocalizations.of(context)!.others}",
                    textColor: (find_controller.isDarkModeState ? ColorDark.fontTitle : ColorLight.fontTitle),
                    dividerColor: (find_controller.isDarkModeState ? ColorDark.divider : ColorLight.divider),
                  ),
                  Align(
                    alignment: Alignment.topLeft,
                    child: Text("URL :", style: TextStyle(fontSize: 14)),
                  ),
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Container(
                          child: Text(
                            find_controller.serverURLState == "" || find_controller.serverURLState == "http://" || find_controller.serverURLState == "https://" ? AppLocalizations.of(context)!.server_url_not_configured_first : find_controller.serverURLState,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 1,
                        child: Container(
                          child: GFButton(
                            onPressed: () {
                              AwesomeDialog(
                                context: context,
                                autoDismiss: false,
                                onDismissCallback: (type) async {},
                                dialogType: DialogType.noHeader,
                                headerAnimationLoop: false,
                                animType: AnimType.bottomSlide,
                                title: AppLocalizations.of(context)!.enter_server_url,
                                body: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center, children: [
                                  Align(
                                    alignment: Alignment.center,
                                    child: Text(AppLocalizations.of(context)!.server_url),
                                  ),
                                  Container(
                                    child: Padding(
                                      padding: const EdgeInsets.all(20),
                                      child: FormBuilder(
                                        key: _formKey,
                                        child: FormBuilderTextField(
                                          readOnly: (find_controller.usernameState != ""),
                                          name: 'server_url',
                                          initialValue: find_controller.serverURLState,
                                          decoration: InputDecoration(
                                            labelText: AppLocalizations.of(context)!.server_url_short_text,
                                          ),
                                          autovalidateMode: AutovalidateMode.onUserInteraction,
                                          validator: FormBuilderValidators.compose([
                                            FormBuilderValidators.required(
                                              errorText: AppLocalizations.of(context)!.server_url_error_message_empty,
                                            ),
                                            FormBuilderValidators.url(
                                              requireTld: true,
                                              requireProtocol: true,
                                              errorText: AppLocalizations.of(context)!.server_url_error_message_invalid_url_format,
                                            ),
                                          ]),
                                          onChanged: (value) {},
                                        ),
                                      ),
                                    ),
                                  )
                                ]),
                                showCloseIcon: false,
                                btnCancelText: AppLocalizations.of(context)!.cancel,
                                btnCancelOnPress: () async {
                                  _formKey.currentState!.reset();
                                  Navigator.pop(context);
                                },
                                btnOkText: AppLocalizations.of(context)!.ok,
                                btnOkOnPress: () async {
                                  _formKey.currentState?.save();

                                  String form_value_server_key = _formKey.currentState!.fields['server_url']!.value;

                                  if (_formKey.currentState!.validate() && form_value_server_key != "") {
                                    var lastCharacterInString = form_value_server_key.substring(
                                      form_value_server_key.length - 1,
                                    );
                                    if (lastCharacterInString != "" && lastCharacterInString != "/") {
                                      overlay_loader.Loader.show(
                                        context,
                                        progressIndicator: CircularProgressIndicator(),
                                      );
                                      put_controller.setCurrentServerURLState(
                                        form_value_server_key!,
                                      );
                                      Storage.setDefaultBasicAppSettingsServerURL(
                                        form_value_server_key!,
                                      );
                                      
                                      
                                      GFToast.showToast(
                                        AppLocalizations.of(context)!.form_success_message,
                                        context,
                                      );
                                      
                                      overlay_loader.Loader.hide();
                                      _formKey.currentState!.reset();
                                      Navigator.pop(context);
                                      //find_controller.getPopupMessage(context, "INFO", AppLocalizations.of(context)!.form_success_message,(){Navigator.pop(context);});
                                    } else {
                                      //find_controller.getPopupMessage(context, "INFO", AppLocalizations.of(context)!.server_url_error_message_invalid_url_slashes_format,(){Navigator.pop(context);});
                                      
                                      GFToast.showToast(
                                        AppLocalizations.of(context)!.server_url_error_message_invalid_url_slashes_format,
                                        context,
                                      );
                                      
                                    }
                                  } else {
                                    //find_controller.getPopupMessage(context, "INFO", AppLocalizations.of(context)!.form_error_message_some_form_invalid,(){Navigator.pop(context);});
                                    
                                    GFToast.showToast(
                                      AppLocalizations.of(context)!.form_error_message_some_form_invalid,
                                      context,
                                    );
                                    
                                  }
                                },
                              ).show();
                            },
                            text: AppLocalizations.of(context)!.set,
                            shape: GFButtonShape.pills,
                            fullWidthButton: true,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Align(
                    alignment: Alignment.topLeft,
                    child: Text("${AppLocalizations.of(context)!.printer} MAC Address :", style: TextStyle(fontSize: 14)),
                  ),
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Container(
                          child: Text(
                            find_controller.printerMACAddrState == "" ? "-" : find_controller.printerMACAddrState,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 1,
                        child: Container(
                          child: GFButton(
                            onPressed: () {
                              AwesomeDialog(
                                context: context,
                                autoDismiss: false,
                                onDismissCallback: (type) async {},
                                dialogType: DialogType.noHeader,
                                headerAnimationLoop: false,
                                animType: AnimType.bottomSlide,
                                title: "${AppLocalizations.of(context)!.printer} MAC Address",
                                body: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center, children: [
                                  Align(
                                    alignment: Alignment.center,
                                    child: Text("MAC Address"),
                                  ),
                                  Container(
                                    child: Padding(
                                      padding: const EdgeInsets.all(20),
                                      child: FormBuilder(
                                        key: _formKey,
                                        child: FormBuilderTextField(
                                          readOnly: (find_controller.usernameState != ""),
                                          name: 'printerMACAddr',
                                          initialValue: find_controller.printerMACAddrState,
                                          decoration: InputDecoration(
                                            labelText: "MAC Address",
                                          ),
                                          autovalidateMode: AutovalidateMode.onUserInteraction,
                                          validator: FormBuilderValidators.compose([
                                            FormBuilderValidators.required(
                                              errorText: "MAC Address is Required",
                                            ),
                                          ]),
                                          onChanged: (value) {},
                                        ),
                                      ),
                                    ),
                                  )
                                ]),
                                showCloseIcon: false,
                                btnCancelText: AppLocalizations.of(context)!.cancel,
                                btnCancelOnPress: () async {
                                  _formKey.currentState!.reset();
                                  Navigator.pop(context);
                                },
                                btnOkText: AppLocalizations.of(context)!.ok,
                                btnOkOnPress: () async {
                                  _formKey.currentState?.save();

                                  String form_value_printerMACAddr_key = _formKey.currentState!.fields['printerMACAddr']!.value;

                                  if (_formKey.currentState!.validate() && form_value_printerMACAddr_key != "") {
                                    overlay_loader.Loader.show(
                                      context,
                                      progressIndicator: CircularProgressIndicator(),
                                    );
                                    put_controller.setCurrentPrinterMACAddrState(
                                      form_value_printerMACAddr_key!,
                                    );
                                    Storage.setDefaultBasicAppSettingsPrinterMacAddr(
                                      form_value_printerMACAddr_key!,
                                    );
                                    
                                    
                                    GFToast.showToast(
                                      AppLocalizations.of(context)!.form_success_message,
                                      context,
                                    );
                                    
                                    overlay_loader.Loader.hide();
                                    _formKey.currentState!.reset();
                                    Navigator.pop(context);
                                    //find_controller.getPopupMessage(context, "INFO", AppLocalizations.of(context)!.form_success_message,(){Navigator.pop(context);});
                                  }
                                },
                              ).show();
                            },
                            text: AppLocalizations.of(context)!.set,
                            shape: GFButtonShape.pills,
                            fullWidthButton: true,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(flex: 5,child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text("${AppLocalizations.of(context)!.bypass} Pairing (${AppLocalizations.of(context)!.home}) :", style: TextStyle(fontSize: 14)),
                      ),),
                      Spacer(),
                      Expanded(
                        flex: 1,
                        child: Transform.scale(scale: 1.2,
                        child: GFToggle(
                          onChanged: (value){
                            Storage.setDefaultIsBypassPairingInHomeMode(value!);
                            find_controller.setCurrentIsBypassPairingInHomeModeState(value);
                          },
                          value: find_controller.isBypassPairingInHomeModeState,
                          type: GFToggleType.custom,
                        )),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(flex: 5, child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text("${AppLocalizations.of(context)!.bypass} Pairing (${AppLocalizations.of(context)!.so_detail}) :", style: TextStyle(fontSize: 14)),
                      ),),
                      Spacer(),
                      Expanded(
                        flex: 1,
                        child: Transform.scale(scale: 1.2,
                        child: GFToggle(
                            onChanged: (value){
                              Storage.setDefaultIsBypassPairingInSODetailMode(value!);
                              find_controller.setCurrentIsBypassPairingInSODetailModeState(value);
                            },
                            value: find_controller.isBypassPairingInSODetailModeState,
                            type: GFToggleType.custom,
                        )),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      }
    } catch (e) {}
  }

  Future<bool> _authorizationSection() async {
    bool returns = false;
    String username = "";
    String password = "";
    String usernameDefaultValue = "Administrator";
    String passwordDefaultValue = "00000000";
    await AwesomeDialog(
      context: context,
      autoDismiss: false,
      onDismissCallback: (type) async {},
      dialogType: DialogType.noHeader,
      headerAnimationLoop: false,
      animType: AnimType.bottomSlide,
      title: "Permission Key",
      body: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center, children: [
        Align(
          alignment: Alignment.center,
          child: Text("Permission Key"),
        ),
        Container(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: FormBuilder(
                key: _formKey,
                child: Column(
                  children: [
                    FormBuilderTextField(
                      name: 'username',
                      initialValue: username,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context)!.username,
                      ),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: FormBuilderValidators.compose([
                        FormBuilderValidators.required(
                          errorText: AppLocalizations.of(context)!.form_error_message_some_form_invalid,
                        ),
                      ]),
                      onChanged: (value) {},
                    ),
                    FormBuilderTextField(
                      name: 'password',
                      obscureText: true,
                      initialValue: password,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context)!.password,
                      ),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: FormBuilderValidators.compose([
                        FormBuilderValidators.required(
                          errorText: AppLocalizations.of(context)!.form_error_message_some_form_invalid,
                        ),
                      ]),
                      onChanged: (value) {},
                    ),
                  ],
                )),
          ),
        )
      ]),
      showCloseIcon: false,
      btnCancelText: AppLocalizations.of(context)!.cancel,
      btnCancelOnPress: () async {
        _formKey.currentState!.reset();
        Navigator.pop(context);
      },
      btnOkText: AppLocalizations.of(context)!.ok,
      btnOkOnPress: () async {
        _formKey.currentState?.save();

        String form_value_ur = _formKey.currentState!.fields['username']!.value;
        String form_value_pa = _formKey.currentState!.fields['password']!.value;

        if (_formKey.currentState!.validate() && form_value_ur != "" && form_value_pa != "") {
          if (form_value_ur == usernameDefaultValue && form_value_pa == passwordDefaultValue) {
            
            
            GFToast.showToast(
              AppLocalizations.of(context)!.form_success_message,
              context,
            );
            
            _formKey.currentState!.reset();
            returns = true;
            Navigator.pop(context);
            //find_controller.getPopupMessage(context, "INFO", AppLocalizations.of(context)!.form_success_message,(){Navigator.pop(context);});
          } else {
            //find_controller.getPopupMessage(context, "INFO", AppLocalizations.of(context)!.form_error_message_some_form_invalid,(){Navigator.pop(context);});
            
            GFToast.showToast(
              AppLocalizations.of(context)!.form_error_message_some_form_invalid,
              context,
            );
            
            returns = false;
          }
        } else {
          //find_controller.getPopupMessage(context, "INFO", AppLocalizations.of(context)!.form_error_message_some_form_invalid,(){Navigator.pop(context);});
          
          GFToast.showToast(
            AppLocalizations.of(context)!.form_error_message_some_form_invalid,
            context,
          );
          
          returns = false;
        }
      },
    ).show();
    return returns;
  }

  Future<void> _launchInBrowser(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    } else {
      FlutterWebBrowser.openWebPage(
        url: url,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mode = Provider.of<ThemeProvider>(context);
    final asiProv = Provider.of<AppsettinginfoProvider>(context);
    final put_controller = Get.put(Controller());
    final Controller find_controller = Get.find();
    put_controller.configureThemeMode(mode);
    put_controller.configureServerURL(asiProv);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Const.margin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.general,
            style: theme.textTheme.headline3,
          ),
          const SizedBox(height: Const.space15),
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(Const.radius),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: Const.space15),
              child: Column(
                children: [
                  _BuildSwitchTile(
                    value: mode.isDarkTheme,
                    label: AppLocalizations.of(context)!.dark_mode,
                    onChanged: (v) {
                      put_controller.setCurrentIsDarkModeState(
                        !find_controller.isDarkModeState,
                      );
                      Storage.setDefaultBasicAppSettingsIsDarkMode(
                        find_controller.isDarkModeState,
                      );
                      mode.changeTheme(find_controller.isDarkModeState);

                      FlutterStatusbarcolor.setStatusBarColor((find_controller.isDarkModeState ? ColorLight.fontTitle : ColorDark.fontTitle));
                    },
                  ),
                  _BuildSwitchTile(
                    value: mode.isDarkTheme,
                    label: "${AppLocalizations.of(context)!.set_web_services}, ${AppLocalizations.of(context)!.printer} & ${AppLocalizations.of(context)!.others}",
                    onTap: () => _setWebService(),
                  ),
                  _BuildSwitchTile(
                    value: mode.isDarkTheme,
                    label: AppLocalizations.of(context)!.setting_rfid_tag,
                    onTap: () async {
                      var check = await _authorizationSection();
                      if (check) {
                        UhfGcfh907().writeRfidPage();
                      }
                      //var a = UhfGcfh907().getRFIDList();
                      //var b = "";
                    },
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

class _BuildLanguage extends StatefulWidget {
  const _BuildLanguage({Key? key}) : super(key: key);

  @override
  State<_BuildLanguage> createState() => __BuildLanguageState();
}

class __BuildLanguageState extends State<_BuildLanguage> {
  @override
  void initState() {
    super.initState();
  }

  String language(String val) {
    switch (val) {
      case 'id':
        return AppLocalizations.of(context)!.indonesian_language;
      default:
        return AppLocalizations.of(context)!.english_language;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localeProv = Provider.of<LocaleProvider>(context);
    final put_controller = Get.put(Controller());
    final Controller find_controller = Get.find();
    put_controller.configureLanguage(localeProv);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Const.margin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.language,
            style: theme.textTheme.headline3,
          ),
          const SizedBox(height: Const.space15),
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(Const.radius),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: Const.space15),
              child: Column(
                children: L10n.all.map((locale) {
                  return RadioListTile(
                    value: locale,
                    contentPadding: EdgeInsets.zero,
                    activeColor: theme.primaryColor,
                    title: Align(
                      alignment: Alignment.centerLeft,
                      child: Row(
                        children: [
                          Text(
                            language(locale.languageCode),
                            style: theme.textTheme.bodyText2,
                          )
                        ],
                      ),
                    ),
                    groupValue: find_controller.currentLanguageState,
                    onChanged: (dynamic value) {
                      setState(() {
                        put_controller.setCurrentLanguageState(locale);
                        String languageCodeSelected;
                        if (locale.languageCode == 'vi') {
                          languageCodeSelected = "vi_VN";
                        } else if (locale.languageCode == 'th') {
                          languageCodeSelected = "th_TH";
                        } else if (locale.languageCode == 'id') {
                          languageCodeSelected = "id_ID";
                        } else {
                          languageCodeSelected = "en";
                        }
                        Storage.setDefaultBasicAppSettingsLanguage(
                          languageCodeSelected,
                        );
                        localeProv.setLocale(locale);
                      });
                    },
                  );
                }).toList(),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class _BuildSwitchTile extends StatelessWidget {
  const _BuildSwitchTile({
    Key? key,
    required this.value,
    required this.label,
    this.onChanged,
    this.onTap,
  }) : super(key: key);

  final bool value;
  final String label;
  final ValueChanged<bool>? onChanged;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: (onChanged == null) ? onTap : () {},
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: theme.textTheme.bodyText2,
          ),
          if (onChanged == null)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                0,
                10,
                10,
                10,
              ),
              child: Icon(
                Icons.arrow_forward_ios,
                color: theme.disabledColor,
              ),
            )
          else
            Switch(
              value: value,
              activeColor: theme.primaryColor,
              onChanged: onChanged,
            ),
        ],
      ),
    );
  }
}
