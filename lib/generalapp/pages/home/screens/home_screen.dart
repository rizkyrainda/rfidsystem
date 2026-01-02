part of '../home_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _BuildHomeState();
}

class _BuildHomeState extends State<HomeScreen> {
  final _debouncer = Debouncer(milliseconds: 1500);

  final _scrollController = ScrollController();
  late StreamSubscription<bool> _keyboardSubscription;
  late KeyboardVisibilityController _keyboardVisibilityController;

  String? AppVersion;
  String? BuildVersion;

  int counterMainPageReactionState = 0;

  bool isButtonSOClicked = false;

  Future<void> getInfoAppVersion() async {
    PackageInfo AppInfo = await PackageInfo.fromPlatform();
    setState(() {
      AppVersion = "${AppInfo.version}";
      BuildVersion = "${AppInfo.buildNumber}";
    });
  }

  @override
  void initState() {
    super.initState();

    getInfoAppVersion();

    _keyboardVisibilityController = KeyboardVisibilityController();
    _keyboardSubscription = _keyboardVisibilityController.onChange.listen((bool visible) {});
  }

  void dispose() async {
    super.dispose();
  }

  _reactionChanges() async {
    setState(() {
      counterMainPageReactionState = counterMainPageReactionState + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    FlutterStatusbarcolor.setStatusBarColor((find_controller.isDarkModeState == true ? ColorLight.fontTitle : ColorDark.fontTitle));
    final theme = Theme.of(context);
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        appBar: AppBar(title: Text(AppInfo.appname)),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.blue,
                ),
                child: SizedBox(
                  height: 35,
                  width: 35,
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(Const.radius),
                            border: Border.all(
                              width: 1,
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(Const.radius),
                            child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: Image.asset(
                                Assets.logoSpesificApp,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              ListTile(
                title: Text('${AppLocalizations.of(context)!.step_1}'),
                onTap: () {
                  setState((){
                    isButtonSOClicked=true;
                  });
                  Navigator.pop(context);
                },
              ),
              find_controller.isBypassPairingInHomeModeState ? ListTile(
                title: Text('${AppLocalizations.of(context)!.pairing_form}'),
                onTap: () {
                  Navigator.pop(context);
                  Get.toNamed(UIRoutes.pairing_form, arguments: ["?????"]);
                },
              ) : SizedBox.shrink(),
            ],
          ),
        ),
        body: Stack(
          children: [
            const _BuildBackgroundImage(),
            const _BuildGradient(),
            Padding(
              padding: const EdgeInsets.only(top: 30, bottom: 0),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Spacer(flex: 1),
                      Expanded(
                        flex: 15,
                        child: _BuildTopLeftMenu(BuildVersion: BuildVersion, AppVersion: AppVersion),
                      ),
                      const Spacer(flex: 1),
                      Expanded(
                        flex: 15,
                        child: _BuildTopRightMenu(),
                      ),
                      const Spacer(flex: 1),
                    ],
                  ),
                  isButtonSOClicked==false ? const SizedBox(
                    height: 50,
                  ):SizedBox.shrink(),
                  isButtonSOClicked==false ? RichText(
                    text: TextSpan(
                      children: [
                        WidgetSpan(
                          child: FaIcon(FontAwesomeIcons.scroll, size: 150, color: Colors.white,),
                        ),
                      ],
                    ),
                  ):SizedBox.shrink(),
                  isButtonSOClicked==false ? const SizedBox(
                    height: 20,
                  ): SizedBox.shrink(),
                  isButtonSOClicked==false ? Container(
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(top:10, left:15),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () async {
                            setState((){
                              isButtonSOClicked=true;
                            });
                          },
                          style: ButtonStyle(shape: MaterialStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.0), side: BorderSide(color: Colors.blue)))),
                          icon: const FaIcon(
                            FontAwesomeIcons.bars,
                            size: 20,
                            color: Colors.white,
                          ),
                          label: Text(AppLocalizations.of(context)!.step_1_desc, style: TextStyle(fontSize: 20)),
                        ),
                        find_controller.isBypassPairingInHomeModeState ? SizedBox(width: 10,) : SizedBox.shrink(),
                        find_controller.isBypassPairingInHomeModeState ? ElevatedButton.icon(
                          onPressed: () async {
                            Get.toNamed(UIRoutes.pairing_form, arguments: ["?????"]);
                          },
                          style: ButtonStyle(shape: MaterialStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.0), side: BorderSide(color: Colors.blue)))),
                          icon: const FaIcon(
                            FontAwesomeIcons.bars,
                            size: 20,
                            color: Colors.white,
                          ),
                          label: Text("${AppLocalizations.of(context)!.pairing_form}", style: TextStyle(fontSize: 20)),
                        ) : SizedBox.shrink(),
                      ],
                    ),
                  ): Expanded(
                    flex: 6,
                    child: _BuildBody(
                      scrollController: _scrollController,
                      reactionChanges: _reactionChanges,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
