import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.title,
    required this.example,
    this.isDescription = false,
    this.controller,
    this.validator,
    this.onChanged,
    this.onSaved,
    this.onFieldSubmitted,
    this.initialValue,
    this.focusNode,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.enabled = true,
    this.readOnly = false,
    this.obscureText = false,
    this.autovalidateMode,
  });

  final String title;
  final String example;
  final bool isDescription;
  final TextEditingController? controller;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final FormFieldSetter<String>? onSaved;
  final ValueChanged<String>? onFieldSubmitted;
  final String? initialValue;
  final FocusNode? focusNode;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final bool enabled;
  final bool readOnly;
  final bool obscureText;
  final AutovalidateMode? autovalidateMode;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      onChanged: onChanged,
      onSaved: onSaved,
      onFieldSubmitted: onFieldSubmitted,
      initialValue: initialValue,
      focusNode: focusNode,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      textCapitalization: textCapitalization,
      maxLines: maxLines,
      minLines: minLines,
      maxLength: maxLength,
      enabled: enabled,
      readOnly: readOnly,
      obscureText: obscureText,
      autovalidateMode: autovalidateMode,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.only(
          left: ConstantSizes.defaultSpace - 10,
          right: ConstantSizes.defaultSpace - 10,
          top: isDescription ? 30 : 10,
          bottom: 10,
        ),
        fillColor: ConstantColors.thirdly.withValues(alpha: 0.1),
        filled: true,
        floatingLabelBehavior: FloatingLabelBehavior.never,
        label: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontFamily: 'SFProDisplay',
                fontSize: 12,
                fontWeight: FontWeight.w300,
                letterSpacing: -0.25,
                color: ConstantColors.textWhite.withValues(alpha: 0.55),
              ),
            ),
            SizedBox(height: 5),
            Text(
              example,
              style: TextStyle(
                fontFamily: 'SFProDisplay',
                fontSize: 10,
                fontWeight: FontWeight.w300,
                letterSpacing: -0.25,
                color: ConstantColors.textWhite.withValues(alpha: 0.35),
              ),
            ),
          ],
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: ConstantColors.thirdly.withValues(alpha: 0.2),
            width: 1,
          ),
          borderRadius: BorderRadius.circular(10),
          gapPadding: 10,
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(
            color: ConstantColors.primary.withValues(alpha: 0.4),
            width: 1,
          ),
          borderRadius: BorderRadius.circular(10),
          gapPadding: 10,
        ),
      ),
      cursorColor: ConstantColors.fourthLight,
      style: TextStyle(
        fontFamily: 'SFProDisplay',
        fontSize: 12,
        fontWeight: FontWeight.w300,
        letterSpacing: -0.25,
        color: ConstantColors.textWhite,
      ),
    );
  }
}
