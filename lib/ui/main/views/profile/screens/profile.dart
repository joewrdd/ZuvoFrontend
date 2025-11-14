import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/ui/main/views/profile/screens/widgets/user_social_interactions.dart';
import 'package:zuvo/ui/main/views/profile/screens/widgets/user_posts.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () => Get.back(),
              child: Container(
                width: 35,
                height: 35,
                decoration: BoxDecoration(
                  color:
                      isDark
                          ? ConstantColors.thirdly.withValues(alpha: 0.17)
                          : ConstantColors.fourthDark.withValues(alpha: 0.37),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  LucideIcons.moveLeft,
                  size: 15,
                  color: ConstantColors.textWhite,
                ),
              ),
            ),
            const SizedBox(width: 20),
            Text(
              'joewrdd',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
      body: Column(children: [UserSocialInteractions(), UserPosts()]),
    );
  }
}
