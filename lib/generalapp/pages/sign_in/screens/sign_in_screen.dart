part of '../sign_in_page.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({Key? key}) : super(key: key);

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool _obscureText = true;
  bool _isLoading = false;
  final put_controller = Get.put(Controller());
  final Controller find_controller = Get.find();
  final _formKey = GlobalKey<FormBuilderState>();
  late FocusNode _formUsernameFocusNode;
  late FocusNode _formPasswordFocusNode;
  bool hideIconSettings = false;
  late StreamSubscription<bool> _keyboardSubscription;
  late KeyboardVisibilityController _keyboardVisibilityController;

  @override
  void initState() {
    super.initState();
    _formUsernameFocusNode = new FocusNode();
    _formPasswordFocusNode = new FocusNode();
    _keyboardVisibilityController = KeyboardVisibilityController();
    _formUsernameFocusNode.addListener(() {
      hideIconSettings = _formUsernameFocusNode.hasFocus;
    });
    _formPasswordFocusNode.addListener(() {
      hideIconSettings = _formPasswordFocusNode.hasFocus;
    });
    _keyboardSubscription = _keyboardVisibilityController.onChange.listen((bool visible) {
      hideIconSettings = visible;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final asiProv = Provider.of<AppsettinginfoProvider>(context);
    final aiProv = Provider.of<AccountinfoProvider>(context);
    var basicAppSettings = Storage.getBasicAppSettings();

    put_controller.configureAccountInfo(aiProv);
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        body: Stack(
          children: [
            const _BuildBackgroundImage(),
            FormBuilder(
              key: _formKey,
              child: _BuildBody(
                children: [
                  const _BuildHeader(),
                  const SizedBox(height: Const.space15),
                  _BuildUsernameTextField(
                    name: 'username',
                    focusNode: _formUsernameFocusNode,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: FormBuilderValidators.compose([
                      FormBuilderValidators.required(),
                    ]),
                  ),
                  const SizedBox(height: Const.space15),
                  _BuildPasswordTextField(
                    name: 'password',
                    focusNode: _formPasswordFocusNode,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: FormBuilderValidators.compose([
                      FormBuilderValidators.required(),
                    ]),
                    obscureText: _obscureText,
                    onObscureTextTap: () {
                      setState(() => _obscureText = !_obscureText);
                    },
                  ),
                  const SizedBox(height: Const.space15),
                  Text(
                    '${AppLocalizations.of(context)!.server_url_short_text} : < ${asiProv.serverURL != "" && asiProv.serverURL != "http://" && asiProv.serverURL != "https://" ? asiProv.serverURL : AppLocalizations.of(context)!.server_url_not_configured_first} >',
                    style: theme.textTheme.subtitle2,
                  ),
                  const SizedBox(height: Const.space15),
                  CustomElevatedButton(
                    onTap: () async {
                      _formKey.currentState?.save();

                      var form_value_username_key = _formKey.currentState!.fields['username']!.value;
                      var form_value_password_key = _formKey.currentState!.fields['password']!.value;
                      if (asiProv.serverURL != "") {
                        if (form_value_username_key != null && form_value_password_key != null) {
                          if (_formKey.currentState!.validate()) {
                            setState(() => _isLoading = true);
                            var accountResetInStorage = Storage.destroyAccountInfo();
                            var accountLocationResetInStorage = Storage.destroyAccountInfoLocation();
                            aiProv.clearUsername();
                            aiProv.clearNpk();
                            aiProv.clearRole();
                            aiProv.clearToken();
                            aiProv.clearRefreshToken();
                            aiProv.clearApiKey();
                            aiProv.clearLocationNo();
                            var account_npk = "";
                            List<dynamic> account_role;
                            var account_username = form_value_username_key;
                            String? account_token;
                            String? account_refreshToken;
                            String? account_apikey;
                            List<dynamic> account_location_no;
                            var loginProcess = await Services.Login(find_controller.serverURLState, form_value_username_key, form_value_password_key);
                            if (loginProcess["success"] == true) {
                              account_npk = loginProcess["npk"];
                              account_token = loginProcess["token"];
                              account_location_no = loginProcess["locationNo"];
                              account_role = loginProcess["role"];
                              account_refreshToken = loginProcess["refreshToken"];
                              account_apikey = loginProcess["apikey"];

                              Storage.saveAccountInfo(
                                account_username,
                                account_npk,
                                account_role,
                                account_token.toString(),
                                account_refreshToken.toString(),
                                account_apikey,
                              );
                              List<String> locno = [];
                              account_location_no.forEach((element) {
                                Storage.saveAccountInfoLocation(element["LOCATION_NO"]);
                                locno.add(element["LOCATION_NO"]);
                              });

                              find_controller.setUsernameState(account_username);
                              find_controller.setNpkState(account_npk);
                              find_controller.setRoleState(account_role);
                              find_controller.setTokenState(account_token.toString());
                              find_controller.setRefreshTokenState(account_refreshToken.toString());
                              find_controller.setApiKeyState(account_apikey.toString());
                              find_controller.setLocationNoState(locno);

                              aiProv.setUsername(
                                account_username,
                              );
                              aiProv.setNpk(
                                account_npk,
                              );
                              aiProv.setRole(
                                account_role,
                              );
                              aiProv.setToken(
                                account_token.toString(),
                              );
                              aiProv.setRefreshToken(
                                account_refreshToken.toString(),
                              );
                              aiProv.setApiKey(
                                account_apikey.toString(),
                              );
                              aiProv.setLocationNo(
                                locno,
                              );
                              setState(() => _isLoading = false);
                              find_controller.getPopupMessage(context, "INFO", AppLocalizations.of(context)!.form_signin_success_message + account_username + "(${account_npk})",(){
                                Get.toNamed<dynamic>(UIRoutes.home);
                              });
                              /*
                              GFToast.showToast(
                                AppLocalizations.of(context)!.form_signin_success_message + account_username + "(${account_npk})",
                                context,
                              );
                              */

                              
                            } else {
                              //Failed Login
                              find_controller.getPopupMessage(context, "INFO", AppLocalizations.of(context)!.form_signin_failed_message,(){});
                              /*
                              GFToast.showToast(
                                AppLocalizations.of(context)!.form_signin_failed_message,
                                context,
                              );
                              */
                              setState(() => _isLoading = false);
                            }
                          }
                        } else {
                          find_controller.getPopupMessage(context, "INFO", AppLocalizations.of(context)!.form_error_message_some_form_invalid,(){});
                          /*
                          GFToast.showToast(
                            AppLocalizations.of(context)!.form_error_message_some_form_invalid,
                            context,
                          );
                          */
                          setState(() => _isLoading = false);
                        }
                      } else {
                        find_controller.getPopupMessage(context, "INFO", AppLocalizations.of(context)!.server_url_not_configured_first,(){});
                        /*
                        GFToast.showToast(
                          AppLocalizations.of(context)!.server_url_not_configured_first,
                          context,
                        );
                        */
                        setState(() => _isLoading = false);
                      }
                    },
                    isLoading: _isLoading,
                    labelLoading: AppLocalizations.of(context)!.signing,
                    label: AppLocalizations.of(context)!.sign_in,
                  ),
                ],
              ),
            ),
            Align(
              alignment: FractionalOffset.bottomRight,
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Visibility(
                  visible: !hideIconSettings,
                  child: IconButton(
                    icon: Icon(
                      FeatherIcons.settings,
                      color: (find_controller.isDarkModeState ? ColorDark.fontTitle : theme.primaryColor),
                    ),
                    onPressed: () {
                      Get.toNamed<dynamic>(UIRoutes.setting);
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
