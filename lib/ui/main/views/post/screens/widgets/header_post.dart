import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/routes/routes.dart';
import 'package:zuvo/ui/main/views/post/controllers/post_controller.dart';
import 'package:zuvo/ui/main/views/post/controllers/post_info_controller.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class PostHeader extends StatelessWidget {
  const PostHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final postController = Get.find<PostController>();
    final isDark = HelperFunctions.isDarkMode(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color:
                isDark
                    ? ConstantColors.fourthLight.withValues(alpha: 0.15)
                    : ConstantColors.fourthDark.withValues(alpha: 0.15),
            width: 0.5,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 50),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () => Get.back(),
              child: Icon(
                Icons.close,
                color: isDark ? Colors.white : Colors.black,
                size: 28,
              ),
            ),
            Text(
              'New post',
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black,
                fontSize: 15,
                fontWeight: FontWeight.w600,
                fontFamily: 'SFProDisplay',
              ),
            ),
            GestureDetector(
              onTap: () {
                final postInfoController = Get.put(PostInfoController());
                postInfoController.setSelectedAssets(postController.selectedAssets);
                Get.toNamed(CustomRoutes.postInfo);
              },
              child: Text(
                'Next',
                style: TextStyle(
                  color: ConstantColors.primary,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'SFProDisplay',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
