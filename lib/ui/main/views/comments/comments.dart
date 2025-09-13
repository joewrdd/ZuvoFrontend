import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/common/styles/mock/divider.dart';
import 'package:zuvo/ui/main/views/comments/controllers/comment_controller.dart';
import 'package:zuvo/ui/main/views/comments/widgets/single_comment.dart';
import 'package:zuvo/ui/main/views/comments/widgets/giphy_widget.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class CommentsScreen extends StatelessWidget {
  const CommentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);

    Get.put(CommentController());
    final controller = CommentController.instance;

    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: BoxDecoration(
        color:
            isDark
                ? const Color.fromARGB(255, 25, 26, 28)
                : ConstantColors.light,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(ConstantSizes.borderRadiusLg),
          topRight: Radius.circular(ConstantSizes.borderRadiusLg),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                top: ConstantSizes.spaceBtwItems / 4,
              ),
              child: Text(
                'Comments',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                  height: 0.1,
                  color:
                      isDark
                          ? ConstantColors.fourthLight
                          : ConstantColors.fourthDark,
                ),
              ),
            ),
            const SizedBox(height: ConstantSizes.spaceBtwItems + 3.5),
            CustomDivider(
              color:
                  isDark
                      ? ConstantColors.fourthLight.withValues(alpha: 0.02)
                      : ConstantColors.fourthDark.withValues(alpha: 0.02),
            ),
            Expanded(
              child: Obx(
                () => ListView.builder(
                  shrinkWrap: true,
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: controller.comments.length,
                  itemBuilder: (context, index) {
                    final comment = controller.comments[index];
                    return SingleCommentWidget(comment: comment);
                  },
                ),
              ),
            ),
            CustomDivider(
              color:
                  isDark
                      ? ConstantColors.fourthLight.withValues(alpha: 0.02)
                      : ConstantColors.fourthDark.withValues(alpha: 0.02),
            ),
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundImage: AssetImage(ConstantImages.testUser1),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(40),
                        border: Border.all(
                          color:
                              isDark
                                  ? ConstantColors.darkerGrey.withValues(
                                    alpha: 0.2,
                                  )
                                  : ConstantColors.darkGrey.withValues(
                                    alpha: 0.2,
                                  ),
                          width: 0.5,
                        ),
                      ),
                      child: TextField(
                        cursorColor: ConstantColors.primary,
                        cursorHeight: 15,
                        decoration: InputDecoration(
                          hintText: 'What do you think of this?',
                          hintStyle: TextStyle(
                            color:
                                isDark
                                    ? ConstantColors.darkGrey.withValues(
                                      alpha: 0.5,
                                    )
                                    : ConstantColors.primaryGrey.withValues(
                                      alpha: 0.5,
                                    ),
                            fontSize: 14,
                            fontFamily: 'SFProDisplay',
                          ),
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          focusedErrorBorder: InputBorder.none,
                          fillColor: Colors.transparent,
                          filled: true,
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                        style: TextStyle(
                          color:
                              isDark
                                  ? ConstantColors.light
                                  : ConstantColors.dark,
                          fontSize: 14,
                          fontFamily: 'SFProDisplay',
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        showDragHandle: false,
                        builder:
                            (context) => GiphyWidget(
                              onGifSelected: (gif) {
                                //TODO: Handle GIF Selection
                                // TODO: Add Selected GIF To Controller
                              },
                            ),
                      );
                    },
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        LucideIcons.smile400,
                        size: 24,
                        color:
                            isDark
                                ? ConstantColors.darkGrey
                                : ConstantColors.primaryGrey,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
