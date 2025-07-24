import 'package:flutter/material.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/common/buttons/tappable_text.dart';

class RememberForgetWidget extends StatelessWidget {
  const RememberForgetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Transform.scale(
                scale: 0.8,
                child: Checkbox(
                  value: true,
                  onChanged: (value) {},
                  activeColor: ConstantColors.primary,
                  checkColor: ConstantColors.textWhite,
                  visualDensity: VisualDensity.compact,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
              Text(
                'Remember Me',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'SFProDisplay',
                  color:
                      isDark
                          ? ConstantColors.textWhite
                          : ConstantColors.darkBlack,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 18),
          child: TappableTextButton(
            text: 'Forgot Password?',
            onTap: () {},
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
            textColor: ConstantColors.primary,
            fadedColor: ConstantColors.primary.withValues(alpha: 0.75),
          ),
        ),
      ],
    );
  }
}
