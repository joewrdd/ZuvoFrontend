import 'package:flutter/material.dart';
import 'package:zuvo/ui/main/views/post/screens/widgets/action_button_post.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class TabContainerSwitchWidget extends StatelessWidget {
  const TabContainerSwitchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color:
                isDark
                    ? ConstantColors.fourthLight.withValues(alpha: 0.15)
                    : ConstantColors.fourthDark.withValues(alpha: 0.15),
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ActionButtonPost(text: 'POST', isSelected: true),
          ActionButtonPost(text: 'THOUGHTS', isSelected: false),
        ],
      ),
    );
  }
}
