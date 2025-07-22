import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              ConstantImages.msgIcon,
              width: 90,
              height: 90,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: ConstantSizes.spaceBtwItems),
            Text(
              'Hi new friend, I\'m Zuv',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isDark ? ConstantColors.light : ConstantColors.darkBlack,
                fontFamily: 'SFProDisplay',
                letterSpacing: -0.9,
                wordSpacing: 0.01,
              ),
            ),
            Text(
              'welcome to Zuvo',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isDark ? ConstantColors.light : ConstantColors.darkBlack,
                fontFamily: 'SFProDisplay',
                letterSpacing: -0.9,
                wordSpacing: 0.01,
              ),
            ),
            const SizedBox(height: ConstantSizes.spaceBtwItems + 5),
            Text(
              'Enter your email to get started',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color:
                    isDark
                        ? ConstantColors.fourthLight
                        : ConstantColors.fourthDark,
                fontFamily: 'SFProDisplay',
                letterSpacing: -0.9,
                wordSpacing: 0.01,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
