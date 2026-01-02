part of '../home_page.dart';

class _BuildBackgroundImage extends StatelessWidget {
  const _BuildBackgroundImage({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Image.asset(
        Assets.bgMain,
        fit: BoxFit.cover,
      ),
    );
  }
}
