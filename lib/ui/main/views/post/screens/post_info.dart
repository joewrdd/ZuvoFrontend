import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/common/styles/mock/divider.dart';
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
    final isDark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
      body: SafeArea(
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
                            SizedBox(height: ConstantSizes.spaceBtwItemsSmall),
                            AddCaptionWidget(),
                            SizedBox(height: ConstantSizes.spaceBtwItemsSmall),
                            AddLocationComponent(),
                            ListTilePostInfo(
                              title: 'Mention people',
                              icon: HugeIcons.strokeRoundedUserSharing,
                              trailingIcon: LucideIcons.chevronRight,
                            ),
                            ListTilePostInfo(
                              title: 'Add AI Label',
                              icon: HugeIcons.strokeRoundedAiChip,
                              trailingIcon: LucideIcons.chevronRight,
                              isSwitch: true,
                              subtitle:
                                  'We require you to label certain realistic content that\'s made with AI',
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
                            SizedBox(height: ConstantSizes.spaceBtwItemsSmall),
                            ListTilePostInfo(
                              title: 'Audience',
                              icon: HugeIcons.strokeRoundedEye,
                              trailingIcon: LucideIcons.chevronRight,
                              trailingText: 'Public',
                              isTrailingTextIcon: true,
                            ),
                            ListTilePostInfo(
                              title: 'Turn off commenting',
                              icon: HugeIcons.strokeRoundedCommentBlock01,
                              trailingIcon: LucideIcons.chevronRight,
                              isSwitch: true,
                            ),
                            ListTilePostInfo(
                              title: 'Hide like count on this post',
                              icon: HugeIcons.strokeRoundedHeartRemove,
                              trailingIcon: LucideIcons.chevronRight,
                              isSwitch: true,
                              subtitle:
                                  "Only you will see the total number of likes and views on this post. You can change this later by going to the ... menu at the top of the post. To hide like counts on other people’s posts, go to your account settings.",
                            ),
                            ListTilePostInfo(
                              title: 'Hide share count on this post',
                              icon: HugeIcons.strokeRoundedLegalHammer,
                              trailingIcon: LucideIcons.chevronRight,
                              isSwitch: true,
                              subtitle:
                                  "Only you will see the number of likes and shares on this post. You can change this later by going to the ... menu at the top of the post. You can hide the number of likes and shares on post from other accounts by going to your account settings.",
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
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
          child: Container(
            height: 45,
            width: double.infinity,
            decoration: BoxDecoration(
              color: ConstantColors.primary,
              borderRadius: BorderRadius.circular(ConstantSizes.cardRadiusMd),
            ),
            child: Center(
              child: Text(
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
    );
  }
}
