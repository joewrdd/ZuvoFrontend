import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:micro_loaders/widgets/dual_dot_loader.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/common/styles/mock/divider.dart';
import 'package:zuvo/ui/main/views/post/controllers/post_creation_controller.dart';
import 'package:zuvo/ui/main/views/post/screens/components/add_caption.dart';
import 'package:zuvo/ui/main/views/post/screens/components/add_location.dart';
import 'package:zuvo/ui/main/views/post/screens/components/image_list_builder.dart';
import 'package:zuvo/ui/main/views/post/screens/components/header_post_info.dart';
import 'package:zuvo/ui/main/views/post/screens/components/list_tile_post_info.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class PostInfoScreen extends StatelessWidget {
  const PostInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PostCreationController>();
    final isDark = HelperFunctions.isDarkMode(context);

    return Scaffold(
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
      body: SafeArea(
        child: Form(
          key: controller.postFormKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PostInfoHeader(),
              Expanded(
                child: SingleChildScrollView(
                  physics: AlwaysScrollableScrollPhysics(),
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                            left: ConstantSizes.iconSm,
                            right: ConstantSizes.iconSm,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: ConstantSizes.spaceBtwItems),
                              ImageListBuilderWidget(),
                              SizedBox(
                                height: ConstantSizes.spaceBtwItemsSmall,
                              ),
                              AddCaptionWidget(),
                              SizedBox(
                                height: ConstantSizes.spaceBtwItemsSmall,
                              ),
                              AddLocationComponent(),
                              ListTilePostInfo(
                                title: 'Mention people',
                                icon: HugeIcons.strokeRoundedUserSharing,
                                trailingIcon: LucideIcons.chevronRight,
                              ),
                              Obx(
                                () => ListTilePostInfo(
                                  title: 'Add AI Label',
                                  icon: HugeIcons.strokeRoundedAiChip,
                                  trailingIcon: LucideIcons.chevronRight,
                                  isSwitch: true,
                                  subtitle:
                                      'We require you to label certain realistic content that\'s made with AI',
                                  onTap: controller.toggleAiLabel,
                                  switchValue: controller.aiLabelEnabled,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: ConstantSizes.spaceBtwItemsSmall),
                        CustomDivider(
                          color: ConstantColors.darkerGrey.withValues(
                            alpha: 0.25,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(
                            left: ConstantSizes.iconSm,
                            right: ConstantSizes.iconSm,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: ConstantSizes.spaceBtwItemsSmall,
                              ),
                              Obx(
                                () => ListTilePostInfo(
                                  title: 'Audience',
                                  icon: HugeIcons.strokeRoundedEye,
                                  trailingIcon: LucideIcons.chevronRight,
                                  trailingText: controller.postVisibility.name,
                                  isTrailingTextIcon: true,
                                ),
                              ),
                              Obx(
                                () => ListTilePostInfo(
                                  title: 'Turn off commenting',
                                  icon: HugeIcons.strokeRoundedCommentBlock01,
                                  trailingIcon: LucideIcons.chevronRight,
                                  isSwitch: true,
                                  onTap: controller.toggleComments,
                                  switchValue: !controller.commentsEnabled,
                                ),
                              ),
                              Obx(
                                () => ListTilePostInfo(
                                  title: 'Hide like count on this post',
                                  icon: HugeIcons.strokeRoundedHeartRemove,
                                  trailingIcon: LucideIcons.chevronRight,
                                  isSwitch: true,
                                  subtitle:
                                      "Only you will see the total number of likes and views on this post. You can change this later by going to the ... menu at the top of the post. To hide like counts on other people's posts, go to your account settings.",
                                  onTap: controller.toggleHideLikeCount,
                                  switchValue: controller.hideLikeCount,
                                ),
                              ),
                              Obx(
                                () => ListTilePostInfo(
                                  title: 'Hide share count on this post',
                                  icon: HugeIcons.strokeRoundedLegalHammer,
                                  trailingIcon: LucideIcons.chevronRight,
                                  isSwitch: true,
                                  subtitle:
                                      "Only you will see the number of likes and shares on this post. You can change this later by going to the ... menu at the top of the post. You can hide the number of likes and shares on post from other accounts by going to your account settings.",
                                  onTap: controller.toggleHideShareCount,
                                  switchValue: controller.hideShareCount,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Error Display Section
                        Obx(() {
                          final errors = <String>[];
                          if (controller.generalError != null) {
                            errors.add(controller.generalError!);
                          }
                          if (controller.captionError != null) {
                            errors.add('Caption: ${controller.captionError!}');
                          }
                          if (controller.mediaError != null) {
                            errors.add('Media: ${controller.mediaError!}');
                          }
                          if (controller.tagsError != null) {
                            errors.add('Tags: ${controller.tagsError!}');
                          }

                          if (errors.isNotEmpty) {
                            return Padding(
                              padding: const EdgeInsets.all(16),
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: ConstantColors.error.withValues(
                                    alpha: 0.1,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: ConstantColors.error.withValues(
                                      alpha: 0.3,
                                    ),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children:
                                      errors
                                          .map(
                                            (error) => Padding(
                                              padding: const EdgeInsets.only(
                                                bottom: 4,
                                              ),
                                              child: Text(
                                                '• $error',
                                                style: TextStyle(
                                                  color: ConstantColors.error,
                                                  fontSize: 12,
                                                  fontFamily: 'SFProDisplay',
                                                ),
                                              ),
                                            ),
                                          )
                                          .toList(),
                                ),
                              ),
                            );
                          }
                          return const SizedBox.shrink();
                        }),

                        // Loading States Display
                        Obx(() {
                          if (controller.isUploadingMedia) {
                            return Padding(
                              padding: const EdgeInsets.all(16),
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: ConstantColors.primary.withValues(
                                    alpha: 0.1,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: ConstantColors.primary.withValues(
                                      alpha: 0.3,
                                    ),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    SizedBox(
                                      height: 16,
                                      width: 16,
                                      child: CircleDualDotsLoader(
                                        dotColor: ConstantColors.primary,
                                        size: 12,
                                        color: ConstantColors.primary,
                                        duration: 2000,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      'Uploading media files...',
                                      style: TextStyle(
                                        color: ConstantColors.primary,
                                        fontSize: 12,
                                        fontFamily: 'SFProDisplay',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }
                          return const SizedBox.shrink();
                        }),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color:
                  isDark
                      ? ConstantColors.fourthLight.withValues(alpha: 0.05)
                      : ConstantColors.fourthDark.withValues(alpha: 0.05),
              width: 0.5,
            ),
          ),
          color: isDark ? ConstantColors.dark : ConstantColors.light,
        ),
        child: Padding(
          padding: EdgeInsets.only(
            left: ConstantSizes.iconSm,
            right: ConstantSizes.iconSm,
            bottom: ConstantSizes.iconLg,
            top: ConstantSizes.iconSm,
          ),
          child: Obx(
            () => GestureDetector(
              onTap:
                  controller.canCreatePost && !controller.isCreatingPost
                      ? controller.createPost
                      : null,
              child: Container(
                height: 45,
                width: double.infinity,
                decoration: BoxDecoration(
                  color:
                      controller.canCreatePost && !controller.isCreatingPost
                          ? ConstantColors.primary
                          : ConstantColors.primary.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(
                    ConstantSizes.cardRadiusMd,
                  ),
                ),
                child: Center(
                  child:
                      controller.isCreatingPost
                          ? SizedBox(
                            height: 20,
                            width: 20,
                            child: CircleDualDotsLoader(
                              dotColor: ConstantColors.primary,
                              size: 12,
                              color: ConstantColors.primary,
                              duration: 2000,
                            ),
                          )
                          : Text(
                            "Share",
                            style: TextStyle(
                              color: ConstantColors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'SFProDisplay',
                            ),
                          ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
