import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:micro_loaders/widgets/circle_dots_loader.dart';
import 'package:micro_loaders/widgets/dual_dot_loader.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/common/buttons/tappable_button.dart';
import 'package:zuvo/common/shapes/circular_image.dart';
import 'package:zuvo/ui/main/views/auth/controllers/auth_controller.dart';
import 'package:zuvo/ui/main/views/notis/screens/widgets/likes_noti.dart';
import 'package:zuvo/ui/main/views/notis/screens/widgets/follows_noti.dart';
import 'package:zuvo/ui/main/views/notis/screens/widgets/comments_noti.dart';
import 'package:zuvo/ui/main/views/notis/screens/widgets/switch_user_eng.dart';
import 'package:zuvo/ui/main/views/notis/controllers/inbox_controller.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:rive_animated_icon/rive_animated_icon.dart';

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userController = AuthController.instance;
    final isDark = HelperFunctions.isDarkMode(context);
    final controller = Get.put(InboxController());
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
              image:
                  HelperFunctions.getValidImageUrl(
                    userController.currentUser?.profilePictureUrl,
                  ) ??
                  ConstantImages.placeholderEmptyPost,
              isNetworkImage:
                  HelperFunctions.getValidImageUrl(
                    userController.currentUser?.profilePictureUrl,
                  ) !=
                  null,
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
      body: Obx(() {
        if (controller.isLoading && controller.notifications.isEmpty) {
          return const Center(
            child: CircleDotsLoader(
              size: 40,
              color: ConstantColors.primary,
              duration: 1,
            ),
          );
        }

        if (controller.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  controller.errorMessage ?? 'Something went wrong',
                  style: TextStyle(
                    color: isDark ? ConstantColors.white : ConstantColors.black,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => controller.refreshNotifications(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        if (controller.isEmpty) {
          return CustomMaterialIndicator(
            onRefresh: controller.refreshNotifications,
            backgroundColor: Colors.transparent,
            indicatorBuilder: (context, controller) {
              return Padding(
                padding: const EdgeInsets.all(6.0),
                child: CircleDualDotsLoader(
                  dotColor: ConstantColors.primary,
                  size: 120,
                  color: ConstantColors.primary,
                  duration: 2000,
                ),
              );
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.7,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      RiveAnimatedIcon(
                        riveIcon: RiveIcon.bell,
                        width: 72,
                        height: 72,
                        color: ConstantColors.primary,
                        loopAnimation: true,
                        onTap: () {},
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No notifications yet',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                          fontStyle: FontStyle.italic,
                          color:
                              isDark
                                  ? ConstantColors.darkGrey
                                  : ConstantColors.lightGrey,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Pull down to refresh',
                        style: TextStyle(
                          fontSize: 14,
                          color:
                              isDark
                                  ? ConstantColors.darkGrey
                                  : ConstantColors.lightGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }

        return CustomMaterialIndicator(
          onRefresh: controller.refreshNotifications,
          backgroundColor: Colors.transparent,
          indicatorBuilder: (context, controller) {
            return Padding(
              padding: const EdgeInsets.all(6.0),
              child: CircleDualDotsLoader(
                dotColor: ConstantColors.primary,
                size: 120,
                color: ConstantColors.primary,
                duration: 2000,
              ),
            );
          },
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 12.5, vertical: 10),
            itemCount:
                controller.notifications.length +
                (controller.hasMoreNotifications ? 1 : 0),
            separatorBuilder:
                (context, index) =>
                    const SizedBox(height: ConstantSizes.spaceBtwItems + 5),
            itemBuilder: (context, index) {
              if (index == controller.notifications.length) {
                return controller.isLoadingMore
                    ? const Center(
                      child: CircleDualDotsLoader(
                        dotColor: ConstantColors.primary,
                        size: 12,
                        color: ConstantColors.primary,
                        duration: 2000,
                      ),
                    )
                    : InkWell(
                      highlightColor: Colors.transparent,
                      splashColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      onTap: controller.loadMoreNotifications,
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: ConstantColors.primary.withValues(
                                alpha: 0.1,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Load More',
                                  style: TextStyle(
                                    color: ConstantColors.primary,
                                    fontStyle: FontStyle.italic,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 300),
                                  child:
                                      controller.isLoadingMore
                                          ? Icon(
                                            LucideIcons.loaderPinwheel,
                                            size: 16,
                                            color: ConstantColors.primary,
                                          )
                                          : Icon(
                                            LucideIcons.loaderPinwheel,
                                            size: 16,
                                            color: ConstantColors.primary,
                                          ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
              }

              final notification = controller.notifications[index];

              if (notification.isFollowNotification) {
                return FollowsNotiWidget(notification: notification);
              } else if (notification.isCommentNotification) {
                return CommentsNotiWidget(notification: notification);
              } else if (notification.isLikeNotification) {
                return LikesNotiWidget(notification: notification);
              } else {
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color:
                        notification.read
                            ? Colors.transparent
                            : (isDark
                                    ? ConstantColors.dark
                                    : ConstantColors.light)
                                .withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.notifications,
                        color:
                            isDark
                                ? ConstantColors.darkGrey
                                : ConstantColors.lightGrey,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              notification.title,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                                color:
                                    isDark
                                        ? ConstantColors.white
                                        : ConstantColors.black,
                              ),
                            ),
                            Text(
                              notification.message,
                              style: TextStyle(
                                fontSize: 12,
                                color:
                                    isDark
                                        ? ConstantColors.darkGrey
                                        : ConstantColors.lightGrey,
                              ),
                            ),
                            Text(
                              HelperFunctions.getTimeAgo(
                                notification.createdAt,
                              ),
                              style: const TextStyle(
                                fontSize: 11,
                                color: ConstantColors.darkerGrey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }
            },
          ),
        );
      }),
    );
  }
}
