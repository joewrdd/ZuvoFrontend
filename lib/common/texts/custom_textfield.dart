import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.title,
    required this.example,
    this.isDescription = false,
    this.controller,
    this.onChanged,
    this.maxLines = 1,
    this.minLines,
    this.height,
  });

  final String title;
  final String example;
  final bool isDescription;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final int? maxLines;
  final int? minLines;
  final double? height;

  @override
  Widget build(BuildContext context) {
    Widget textField = TextField(
      controller: controller,
      onChanged: onChanged,
      maxLines: maxLines,
      minLines: minLines,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.only(
          left: ConstantSizes.defaultSpace - 10,
          right: ConstantSizes.defaultSpace - 10,
          top: isDescription ? 30 : 10,
          bottom: 10,
        ),
        errorStyle: TextStyle(
          fontFamily: 'SFProDisplay',
          fontSize: 10,
          fontWeight: FontWeight.w400,
          color: Colors.red,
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
            if (title == 'Prompt') SizedBox(height: 12),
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

    if (height != null) {
      return SizedBox(height: height, child: textField);
    }

    return textField;
  }
}
