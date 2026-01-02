part of '../home_page.dart';

class _BuildGradient extends StatelessWidget {
  const _BuildGradient({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black54,
              Colors.black87,
            ],
          ),
        ),
      ),
    );
  }
}
