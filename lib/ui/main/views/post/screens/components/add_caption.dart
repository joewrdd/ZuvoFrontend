import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class AddCaptionWidget extends StatelessWidget {
  const AddCaptionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return TextField(
      style: TextStyle(
        fontSize: 13,
        fontFamily: 'SFProDisplay',
        fontWeight: FontWeight.w400,
        letterSpacing: -0.5,
      ),
      cursorColor: ConstantColors.primary,
      cursorHeight: 16,
      maxLines: 4,
      decoration: InputDecoration(
        hintText: 'Add a caption...',
        hintStyle: TextStyle(
          color:
              isDark
                  ? ConstantColors.darkerGrey
                  : ConstantColors.darkerGrey.withValues(alpha: 0.55),
          fontSize: 13,
          fontFamily: 'SFProDisplay',
          fontWeight: FontWeight.w400,
        ),
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        errorBorder: InputBorder.none,
        disabledBorder: InputBorder.none,
        focusedErrorBorder: InputBorder.none,
      ),
    );
  }
}
