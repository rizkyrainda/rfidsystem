import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:ultimate_bundle/generalapp/helpers/constants.dart';

class CustomTextFormField extends StatelessWidget {
  final String name;
  final AutovalidateMode autovalidateMode;
  final FormFieldValidator<String>? validator;
  final String hintText;
  final TextInputType? textInputType;
  final bool obscureText;
  final Widget? suffixIcon;
  final ValueChanged<void>? onChanged;
  final int? maxLength;
  final FocusNode? focusNode;

  const CustomTextFormField({
    Key? key,
    required this.name,
    required this.autovalidateMode,
    required this.validator,
    required this.hintText,
    this.textInputType,
    this.obscureText = false,
    this.suffixIcon,
    this.onChanged,
    this.maxLength,
    this.focusNode,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FormBuilderTextField(
      name: name,
      autovalidateMode: autovalidateMode,
      validator: validator,
      style: theme.textTheme.bodyText2,
      keyboardType: textInputType,
      obscureText: obscureText,
      onChanged: onChanged,
      focusNode: focusNode,
      maxLength: maxLength,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: theme.textTheme.subtitle1,
        suffixIcon: suffixIcon,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: Const.space12,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Const.textFieldRadius),
          borderSide: BorderSide(color: theme.disabledColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Const.textFieldRadius),
          borderSide: BorderSide(color: theme.primaryColor),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Const.textFieldRadius),
          borderSide: BorderSide(color: theme.errorColor),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Const.textFieldRadius),
          borderSide: BorderSide(color: theme.errorColor),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Const.textFieldRadius),
          borderSide: BorderSide(color: theme.disabledColor),
        ),
      ),
    );
  }
}
