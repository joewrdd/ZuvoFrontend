import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/ui/main/views/comments/comments.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/rive_like_button.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class UserInteractionsWidget extends StatelessWidget {
  const UserInteractionsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              children: [
                RiveLikeButton(size: 26, onLikeChanged: () {}),
                const SizedBox(width: 3),
                Text(
                  '7,517',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color:
                        isDark
                            ? ConstantColors.fourthLight
                            : ConstantColors.fourthDark,
                  ),
                ),
              ],
            ),
            const SizedBox(width: ConstantSizes.spaceBtwItems / 2),
            Row(
              children: [
                GestureDetector(
                  onTap:
                      () => showModalBottomSheet(
                        backgroundColor:
                            isDark
                                ? const Color.fromARGB(255, 25, 26, 28)
                                : ConstantColors.light,
                        isScrollControlled: true,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        context: context,
                        builder: (context) => const CommentsScreen(),
                      ),
                  child: Icon(LucideIcons.messageCircle, size: 23),
                ),
                const SizedBox(width: 3),
                Text(
                  '43',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color:
                        isDark
                            ? ConstantColors.fourthLight
                            : ConstantColors.fourthDark,
                  ),
                ),
              ],
            ),
            const SizedBox(width: ConstantSizes.spaceBtwItems / 2),
            Row(
              children: [
                Icon(LucideIcons.share2, size: 22),
                const SizedBox(width: 3),
                Text(
                  '490',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color:
                        isDark
                            ? ConstantColors.fourthLight
                            : ConstantColors.fourthDark,
                  ),
                ),
              ],
            ),
          ],
        ),
        Icon(
          LucideIcons.bookmark400,
          size: 23,
          color:
              isDark ? ConstantColors.fourthLight : ConstantColors.fourthDark,
        ),
      ],
    );
  }
}
