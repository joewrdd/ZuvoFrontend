import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zuvo/common/shapes/circular_image.dart';
import 'package:zuvo/ui/main/views/post/models/post_model.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class PostHeaderWidget extends StatelessWidget {
  final PostModel post;
  final Function() onTap;

  const PostHeaderWidget({super.key, required this.post, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 3),
            child: Row(
              children: [
                CustomCircularImage(
                  image:
                      HelperFunctions.getValidImageUrl(
                        post.user?.profilePictureUrl,
                      ) ??
                      ConstantImages.placeholderEmptyPost,
                  isNetworkImage:
                      HelperFunctions.getValidImageUrl(
                        post.user?.profilePictureUrl,
                      ) !=
                      null,
                  width: 30,
                  height: 30,
                  backgroundColor: Colors.transparent,
                  padding: 0,
                ),
                const SizedBox(width: ConstantSizes.spaceBtwItemsSmall / 2),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 2),
                        child: SizedBox(
                          width: 120,
                          child: Text(
                            post.user?.username ?? 'Unknown User',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'SFProDisplay',
                              color:
                                  isDark
                                      ? ConstantColors.light
                                      : ConstantColors.dark,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      if (post.location != null)
                        Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              size: 9.5,
                              color:
                                  isDark
                                      ? ConstantColors.fourthLight
                                      : ConstantColors.fourthDark,
                            ),
                            const SizedBox(width: 2),
                            SizedBox(
                              width: 200,
                              child: Text(
                                post.location!,
                                style: TextStyle(
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w300,
                                  color:
                                      isDark
                                          ? ConstantColors.fourthLight
                                          : ConstantColors.fourthDark,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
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
        ),
        Padding(
          padding: const EdgeInsets.only(
            top: ConstantSizes.spaceBtwItemsSmall,
            right: ConstantSizes.spaceBtwItemsSmall,
          ),
          child: GestureDetector(
            onTap: () {
              onTap();
            },
            child: Icon(
              HugeIcons.strokeRoundedMoreHorizontalCircle01,
              size: 13,
              color:
                  isDark
                      ? ConstantColors.fourthLight
                      : ConstantColors.fourthDark,
            ),
          ),
        ),
      ],
    );
  }
}
