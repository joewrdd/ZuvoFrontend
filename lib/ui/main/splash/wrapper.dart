import 'package:flutter/material.dart';
import 'package:zuvo/ui/main/views/auth/screens/login/login.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';

class SplashWrapper extends StatelessWidget {
  const SplashWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);

    return AnimatedSplashScreen(
      splash: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: isDark ? ConstantColors.dark : ConstantColors.white,
        ),
        child: Center(
          child: Image.asset(
            'assets/lotties/splashScreenGif.gif',
            width: 60,
            height: 60,
            fit: BoxFit.contain,
          ),
        ),
      ),
      nextScreen: const LoginScreen(),
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.white,
      splashIconSize: double.infinity,
      duration: 2000,
      splashTransition: SplashTransition.fadeTransition,
    );
  }
}
