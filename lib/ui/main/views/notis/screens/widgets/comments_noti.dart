import 'package:flutter/material.dart';
import 'package:zuvo/common/shapes/circular_image.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/utils/formatters/formatter.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/rive_like_button.dart';
import 'package:zuvo/common/buttons/tappable_text.dart';
import 'package:zuvo/ui/main/views/notis/models/notification_model.dart';

class CommentsNotiWidget extends StatelessWidget {
  const CommentsNotiWidget({super.key, required this.notification});

  final NotificationModel notification;

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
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
                          if (Formatter.getCommentPreviewFromMetadata(
                                notification.metadata,
                              ) !=
                              null)
                            TextSpan(
                              text:
                                  ' ${Formatter.getCommentPreviewFromMetadata(notification.metadata)}',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w400,
                                fontFamily: 'SFProDisplay',
                                color: ConstantColors.darkerGrey,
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
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        RiveLikeButton(
                          size: 13.5,
                          unlikedColor:
                              isDark
                                  ? ConstantColors.textWhite.withValues(
                                    alpha: 0.55,
                                  )
                                  : ConstantColors.darkBlack.withValues(
                                    alpha: 0.55,
                                  ),
                        ),
                        const SizedBox(width: ConstantSizes.spaceBtwItems / 2),
                        TappableTextButton(
                          text: 'Reply',
                          onTap: () {},
                          fontWeight: FontWeight.w600,
                          fontSize: 10.5,
                          fadedColor:
                              isDark
                                  ? ConstantColors.textWhite.withValues(
                                    alpha: 0.25,
                                  )
                                  : ConstantColors.darkBlack.withValues(
                                    alpha: 0.25,
                                  ),
                          textColor:
                              isDark
                                  ? ConstantColors.textWhite.withValues(
                                    alpha: 0.55,
                                  )
                                  : ConstantColors.darkBlack.withValues(
                                    alpha: 0.55,
                                  ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Builder(
          builder: (context) {
            final imageUrl = Formatter.getPostImageFromMetadata(
              notification.metadata,
            );
            return Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: ConstantColors.darkerGrey.withValues(alpha: 0.3),
                image:
                    imageUrl != null
                        ? () {
                          final validUrl = HelperFunctions.getValidImageUrl(
                            imageUrl,
                          );
                          return validUrl != null
                              ? DecorationImage(
                                image: NetworkImage(validUrl),
                                fit: BoxFit.cover,
                              )
                              : null;
                        }()
                        : null,
              ),
              child:
                  imageUrl == null
                      ? Icon(
                        Icons.image_outlined,
                        color: ConstantColors.darkerGrey,
                        size: 20,
                      )
                      : null,
            );
          },
        ),
      ],
    );
  }
}
