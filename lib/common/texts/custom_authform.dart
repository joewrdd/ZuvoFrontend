import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';

class CustomAuthFormField extends StatelessWidget {
  const CustomAuthFormField({
    super.key,
    required this.title,
    required this.example,
    this.isDescription = false,
    required this.icon,
    required this.iconColor,
    required this.iconSize,
    this.isPassword = false,
  });

  final String title;
  final String example;
  final bool isDescription;
  final IconData icon;
  final Color iconColor;
  final double iconSize;
  final bool isPassword;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType:
          isPassword ? TextInputType.visiblePassword : TextInputType.text,
      obscureText: isPassword,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.only(
          left: ConstantSizes.defaultSpace - 10,
          right: ConstantSizes.defaultSpace - 10,
          top: isDescription ? 30 : 10,
          bottom: 10,
        ),
        prefixIcon: Icon(icon, color: iconColor, size: iconSize),
        suffixIcon:
            isPassword
                ? Icon(
                  Icons.visibility_off_outlined,
                  color: ConstantColors.textWhite,
                  size: 20,
                )
                : null,
        fillColor: ConstantColors.thirdly.withValues(alpha: 0.1),
        filled: true,

        floatingLabelBehavior: FloatingLabelBehavior.never,
        label: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (example.isEmpty) const SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                fontFamily: 'SFProDisplay',
                fontSize: 12,
                fontWeight: FontWeight.w300,
                letterSpacing: -0.25,
                color: ConstantColors.textWhite,
              ),
            ),
            if (example.isNotEmpty) SizedBox(height: 5),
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
