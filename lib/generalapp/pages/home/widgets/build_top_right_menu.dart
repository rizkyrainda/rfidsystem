part of '../home_page.dart';

class _BuildTopRightMenu extends StatelessWidget {
  _BuildTopRightMenu({Key? key}) : super(key: key);

  final put_controller = Get.put(Controller());
  Controller find_controller = Get.find();

  /* Pairing Sample */
  Future<void> pairingBarcodeAsync() async {
    var asyncData = await Services.Pairing(
      find_controller.serverURLState,
      "306931-2",
      "21ALLC-100-0395",
    );
    var a = "";
  }

  /**/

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
        await find_controller.clearAccountData();
        Get.toNamed<dynamic>(UIRoutes.signIn);
      },
    ).show();
  }

  Future<void> getInfoApp(BuildContext context) async {
    final theme = Theme.of(context);
    AwesomeDialog(
      context: context,
      dialogType: DialogType.info,
      headerAnimationLoop: false,
      animType: AnimType.bottomSlide,
      title: AppLocalizations.of(context)!.account_information,
      body: Padding(
        padding: const EdgeInsets.only(
          top: 0.0,
          bottom: 10.0,
          left: 10.0,
          right: 10.0,
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(
                bottom: 10,
              ),
              child: Text(
                "${AppLocalizations.of(context)!.account_information}",
                style: theme.textTheme.headline1,
              ),
            ),
            Column(
              children: [
                Container(
                  width: double.infinity,
                  child: Text(
                    "NPK: \n>${find_controller.npkState}\n\n${AppLocalizations.of(context)!.username}\n>${find_controller.usernameState}",
                  ),
                ),
                Container(
                  width: double.infinity,
                  child: Text(
                    "\n${AppLocalizations.of(context)!.role}:",
                  ),
                ),
                for (var a = 0; a < find_controller.roleState.length; a++) ...[
                  Container(
                    width: double.infinity,
                    child: Text(
                      "> ${find_controller.roleState[a]}",
                    ),
                  ),
                ],
                Container(
                  width: double.infinity,
                  child: Text(
                    "\n${AppLocalizations.of(context)!.location_no}:",
                  ),
                ),
                for (var a = 0; a < find_controller.locationNoState.length; a++) ...[
                  Container(
                    width: double.infinity,
                    child: Text(
                      "> ${find_controller.locationNoState[a]}",
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
      showCloseIcon: true,
    ).show();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        /* Pairing Sample */
        /*
        IconButton(
          icon: const FaIcon(
            FontAwesomeIcons.qrcode,
            color: ColorDark.fontTitle,
          ),
          padding: const EdgeInsets.only(top: 0.0, bottom: 0.0, left: 10.0, right: 0.0),
          constraints: const BoxConstraints(),
          onPressed: () {
            pairingBarcodeAsync();
          },
        ),
        */
        /**/
        IconButton(
          icon: const Icon(
            FeatherIcons.userCheck,
            color: ColorDark.fontTitle,
          ),
          padding: const EdgeInsets.only(top: 0.0, bottom: 0.0, left: 10.0, right: 0.0),
          constraints: const BoxConstraints(),
          onPressed: () {
            getInfoApp(context);
          },
        ),
        IconButton(
          icon: const Icon(
            FeatherIcons.settings,
            color: ColorDark.fontTitle,
          ),
          padding: const EdgeInsets.only(top: 0.0, bottom: 0.0, left: 10.0, right: 0.0),
          constraints: const BoxConstraints(),
          onPressed: () {
            Get.toNamed<dynamic>(UIRoutes.setting);
          },
        ),
        IconButton(
          icon: const Icon(
            FeatherIcons.logOut,
            color: ColorDark.fontTitle,
          ),
          padding: const EdgeInsets.only(top: 0.0, bottom: 0.0, left: 10.0, right: 0.0),
          constraints: const BoxConstraints(),
          onPressed: () {
            signOut(context);
          },
        ),
      ],
    );
  }
}
