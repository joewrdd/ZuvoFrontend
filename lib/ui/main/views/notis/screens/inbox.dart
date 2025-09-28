import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zuvo/common/buttons/tappable_button.dart';
import 'package:zuvo/common/shapes/circular_image.dart';
import 'package:zuvo/ui/main/views/notis/screens/widgets/likes_noti.dart';
import 'package:zuvo/ui/main/views/notis/screens/widgets/follows_noti.dart';
import 'package:zuvo/ui/main/views/notis/screens/widgets/comments_noti.dart';
import 'package:zuvo/ui/main/views/notis/screens/widgets/switch_user_eng.dart';
import 'package:zuvo/ui/main/views/notis/controllers/inbox_controller.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/utils/constants/colors.dart';

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final _ = Get.put(InboxController());
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Inbox',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: isDark ? ConstantColors.white : ConstantColors.black,
            letterSpacing: -0.5,
          ),
        ),
        centerTitle: true,
        leadingWidth: 50,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12.5),
          child: Center(
            child: CustomCircularImage(
              image: ConstantImages.mainUser,
              width: 33,
              height: 33,
              backgroundColor: Colors.transparent,
              padding: 0,
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.5),
            child: TappableIconButton(
              onTap: () {},
              icon: HugeIcons.strokeRoundedSettings02,
              iconColor: isDark ? ConstantColors.white : ConstantColors.black,
              size: 23,
            ),
          ),
        ],
        toolbarHeight: 80,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: Column(
            children: [
              const SwitchUserEngagement(),
              Container(
                color:
                    isDark
                        ? ConstantColors.darkerGrey.withValues(alpha: 0.1)
                        : ConstantColors.grey.withValues(alpha: 0.5),
                height: 0.5,
              ),
            ],
          ),
        ),
      ),
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.5, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const FollowsNotiWidget(),
              const SizedBox(height: ConstantSizes.spaceBtwItems + 5),
              const CommentsNotiWidget(),
              const SizedBox(height: ConstantSizes.spaceBtwItems + 5),
              const LikesNotiWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
