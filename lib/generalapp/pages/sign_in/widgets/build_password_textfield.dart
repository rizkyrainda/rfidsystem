part of '../sign_in_page.dart';

class _BuildPasswordTextField extends StatelessWidget {
  const _BuildPasswordTextField({
    Key? key,
    required this.name,
    required this.autovalidateMode,
    required this.validator,
    required this.obscureText,
    required this.onObscureTextTap,
    this.focusNode,
  }) : super(key: key);

  final String name;
  final AutovalidateMode autovalidateMode;
  final FormFieldValidator<String>? validator;
  final bool obscureText;
  final VoidCallback onObscureTextTap;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return CustomTextFormField(
      name: name,
      focusNode: focusNode,
      autovalidateMode: autovalidateMode,
      validator: validator,
      obscureText: obscureText,
      textInputType: TextInputType.text,
      hintText: AppLocalizations.of(context)!.password,
      suffixIcon: IconButton(
        color: (find_controller.isDarkModeState ? ColorDark.fontTitle : theme.primaryColor),
        onPressed: onObscureTextTap,
        icon: Icon(
          (obscureText == true) ? FeatherIcons.eye : FeatherIcons.eyeOff,
        ),
      ),
    );
  }
}
