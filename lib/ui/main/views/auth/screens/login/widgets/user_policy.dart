import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class UserPolicyWidget extends StatelessWidget {
  const UserPolicyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Padding(
      padding: const EdgeInsets.only(
        left: ConstantSizes.defaultSpace / 1.6,
        right: ConstantSizes.defaultSpace / 1.6,
      ),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w300,
            color:
                isDark
                    ? ConstantColors.textWhite.withValues(alpha: 0.35)
                    : ConstantColors.darkBlack.withValues(alpha: 0.35),
            fontFamily: 'SFProDisplay',
            letterSpacing: -0.25,
            wordSpacing: 0.01,
          ),
          children: [
            const TextSpan(text: 'By continuing, you agree to our '),
            TextSpan(
              text: 'User Agreement',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontFamily: 'SFProDisplay',
                decoration: TextDecoration.underline,
                color:
                    isDark
                        ? ConstantColors.textWhite.withValues(alpha: 0.7)
                        : ConstantColors.darkBlack.withValues(alpha: 0.7),
              ),
              recognizer: TapGestureRecognizer()..onTap = () {},
            ),
            const TextSpan(text: ' and acknowledge that you have read the '),
            TextSpan(
              text: 'Privacy Policy',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
                fontFamily: 'SFProDisplay',
                color:
                    isDark
                        ? ConstantColors.textWhite.withValues(alpha: 0.7)
                        : ConstantColors.darkBlack.withValues(alpha: 0.7),
              ),
              recognizer: TapGestureRecognizer()..onTap = () {},
            ),
            const TextSpan(text: '.'),
          ],
        ),
      ),
    );
  }
}
