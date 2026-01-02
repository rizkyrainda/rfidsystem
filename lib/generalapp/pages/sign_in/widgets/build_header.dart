part of '../sign_in_page.dart';

class _BuildHeader extends StatelessWidget {
  const _BuildHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Text(
          AppLocalizations.of(context)!.sign_in,
          style: theme.textTheme.headline1?.copyWith(color: (find_controller.isDarkModeState ? ColorDark.fontTitle : theme.primaryColor), fontFamily: 'LibraryRecords'),
        ),
        const SizedBox(height: Const.space5),
        Row(
          children: [
            const Spacer(),
            Expanded(
              child: Image.asset(Assets.logoApp),
              flex: 2,
            ),
            const Spacer()
          ],
        ),
        const SizedBox(height: Const.space5),
        Text(
          AppLocalizations.of(context)!.subtitle_sign_in,
          style: theme.textTheme.subtitle2,
        ),
      ],
    );
  }
}
