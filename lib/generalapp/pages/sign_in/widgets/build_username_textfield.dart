part of '../sign_in_page.dart';

class _BuildUsernameTextField extends StatelessWidget {
  const _BuildUsernameTextField({
    Key? key,
    required this.name,
    required this.autovalidateMode,
    required this.validator,
    this.focusNode,
  }) : super(key: key);

  final String name;
  final AutovalidateMode autovalidateMode;
  final FormFieldValidator<String>? validator;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      name: name,
      focusNode: focusNode,
      autovalidateMode: autovalidateMode,
      validator: validator,
      textInputType: TextInputType.text,
      hintText: AppLocalizations.of(context)!.username,
    );
  }
}
