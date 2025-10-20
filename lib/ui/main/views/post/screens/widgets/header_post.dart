import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/routes/routes.dart';
import 'package:zuvo/ui/main/views/post/controllers/post_creation_controller.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class PostHeader extends StatelessWidget {
  const PostHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final postController = Get.find<PostCreationController>();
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
            Obx(() => GestureDetector(
              onTap: postController.selectedAssets.isNotEmpty
                  ? () {
                      Get.toNamed(CustomRoutes.postInfo);
                    }
                  : null,
              child: Text(
                'Next',
                style: TextStyle(
                  color: postController.selectedAssets.isNotEmpty
                      ? ConstantColors.primary
                      : ConstantColors.primary.withValues(alpha: 0.5),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'SFProDisplay',
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }
}
