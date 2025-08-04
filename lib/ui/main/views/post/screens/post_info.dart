import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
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
            Padding(
              padding: EdgeInsets.only(
                left: ConstantSizes.iconSm,
                right: ConstantSizes.iconSm,
              ),
              child: SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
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
                      isAI: true,
                      subtitle:
                          'We require you to label certain realistic content that\'s made with AI',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          left: ConstantSizes.iconSm,
          right: ConstantSizes.iconSm,
          bottom: ConstantSizes.iconLg,
          top: ConstantSizes.iconSm,
        ),
        child: SizedBox(
          height: 45,
          width: double.infinity,
          child: Container(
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
