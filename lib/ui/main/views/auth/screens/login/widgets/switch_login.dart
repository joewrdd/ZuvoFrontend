import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/routes/routes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class SwitchLoginWidget extends StatelessWidget {
  const SwitchLoginWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: () {
        Get.toNamed(CustomRoutes.login);
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Already have an account?",
            style: TextStyle(
              fontFamily: 'SFProDisplay',
              color:
                  isDark
                      ? ConstantColors.textWhite.withValues(alpha: 0.85)
                      : ConstantColors.darkBlack.withValues(alpha: 0.85),
              fontSize: 13,
              fontWeight: FontWeight.w400,
              letterSpacing: -0.9,
              wordSpacing: 0.01,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 4, top: 2),
            child: Icon(
              HugeIcons.strokeRoundedArrowRight01,
              size: 15,
              color:
                  isDark
                      ? ConstantColors.textWhite.withValues(alpha: 0.85)
                      : ConstantColors.darkBlack.withValues(alpha: 0.85),
            ),
          ),
        ],
      ),
    );
  }
}
