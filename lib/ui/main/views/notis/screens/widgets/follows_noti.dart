import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/common/shapes/circular_image.dart';
import 'package:zuvo/ui/main/views/notis/controllers/inbox_controller.dart';
import 'package:zuvo/ui/main/views/notis/models/notification_model.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/utils/formatters/formatter.dart';

class FollowsNotiWidget extends StatelessWidget {
  const FollowsNotiWidget({super.key, required this.notification});

  final NotificationModel notification;

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    final controller = InboxController.instance;
    return Obx(() {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                CustomCircularImage(
                  image:
                      HelperFunctions.getValidImageUrl(
                        notification.relatedUser?.profilePictureUrl,
                      ) ??
                      ConstantImages.placeholderEmptyPost,
                  isNetworkImage:
                      HelperFunctions.getValidImageUrl(
                        notification.relatedUser?.profilePictureUrl,
                      ) !=
                      null,
                  width: 40,
                  height: 40,
                  backgroundColor: Colors.transparent,
                  padding: 0,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: Formatter.getUsernameFromNotification(
                            notification.message,
                            notification.relatedUser?.username,
                          ),
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'SFProDisplay',
                            color:
                                isDark
                                    ? ConstantColors.light
                                    : ConstantColors.dark,
                          ),
                        ),
                        TextSpan(
                          text:
                              ' ${Formatter.getNotificationAction(notification.message)}',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'SFProDisplay',
                            color:
                                isDark
                                    ? ConstantColors.light
                                    : ConstantColors.dark,
                          ),
                        ),
                        TextSpan(
                          text:
                              ' ${HelperFunctions.getTimeAgo(notification.createdAt)}',
                          style: TextStyle(
                            color: ConstantColors.darkerGrey,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'SFProDisplay',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap:
                controller.isFollowingInProgress(
                      notification.relatedUserId ?? '',
                    )
                    ? null
                    : () => controller.toggleFollowUser(
                      notification.relatedUserId ?? '',
                    ),
            child: Container(
              width: 90,
              height: 30,
              decoration: BoxDecoration(
                color:
                    controller.isUserFollowed(notification.relatedUserId ?? '')
                        ? (isDark
                            ? ConstantColors.darkerGrey.withValues(alpha: 0.3)
                            : ConstantColors.grey.withValues(alpha: 0.95))
                        : ConstantColors.primary,
                borderRadius: BorderRadius.circular(
                  ConstantSizes.borderRadiusMd,
                ),
              ),
              child: Center(
                child:
                    controller.isFollowingInProgress(
                          notification.relatedUserId ?? '',
                        )
                        ? SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color:
                                controller.isUserFollowed(
                                      notification.relatedUserId ?? '',
                                    )
                                    ? (isDark
                                        ? ConstantColors.light
                                        : ConstantColors.dark)
                                    : ConstantColors.textWhite,
                          ),
                        )
                        : Text(
                          controller.isUserFollowed(
                                notification.relatedUserId ?? '',
                              )
                              ? 'Following'
                              : 'Follow back',
                          style: TextStyle(
                            color:
                                controller.isUserFollowed(
                                      notification.relatedUserId ?? '',
                                    )
                                    ? (isDark
                                        ? ConstantColors.light
                                        : ConstantColors.dark)
                                    : ConstantColors.textWhite,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'SFProDisplay',
                            letterSpacing: -0.25,
                          ),
                        ),
              ),
            ),
          ),
        ],
      );
    });
  }
}
