part of '../home_page.dart';

class _BuildTopLeftMenu extends StatefulWidget {
  _BuildTopLeftMenu({
    Key? key,
    required this.BuildVersion,
    required this.AppVersion,
  }) : super(key: key);

  String? AppVersion;
  String? BuildVersion;
  @override
  State<_BuildTopLeftMenu> createState() => _BuildTopLeftMenuState();
}

class _BuildTopLeftMenuState extends State<_BuildTopLeftMenu> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        SizedBox(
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
        Expanded(
          flex: 4,
          child: Padding(
            padding: const EdgeInsets.only(left: 5, right: 5),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${AppLocalizations.of(context)!.version} ${widget.AppVersion}",
                  textAlign: TextAlign.center,
                  style: theme.textTheme.subtitle1?.copyWith(color: Colors.white, fontSize: 10),
                ),
                Text(
                  "${AppLocalizations.of(context)!.build_version} ${widget.BuildVersion}",
                  textAlign: TextAlign.center,
                  style: theme.textTheme.subtitle1?.copyWith(
                    color: Colors.white,
                    fontSize: 8,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
