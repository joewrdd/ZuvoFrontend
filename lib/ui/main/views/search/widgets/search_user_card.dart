import 'package:flutter/material.dart';
import 'package:zuvo/common/shapes/circular_image.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/images.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import '../../auth/models/user_model.dart';

class SearchUserCard extends StatelessWidget {
  final UserModel user;
  final VoidCallback? onTap;

  const SearchUserCard({super.key, required this.user, this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap ?? () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        color: Colors.transparent,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Row(
                children: [
                  CustomCircularImage(
                    image:
                        user.profilePictureUrl?.isNotEmpty == true
                            ? user.profilePictureUrl!
                            : ConstantImages.placeholderEmptyPost,
                    width: 44,
                    height: 44,
                    backgroundColor: Colors.transparent,
                    padding: 0,
                    isNetworkImage: user.profilePictureUrl?.isNotEmpty == true,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          user.username,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'SFProDisplay',
                            color:
                                isDark
                                    ? ConstantColors.light
                                    : ConstantColors.dark,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (user.firstName.isNotEmpty ||
                            user.lastName.isNotEmpty)
                          Text(
                            '${user.firstName} ${user.lastName}'.trim(),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'SFProDisplay',
                              color:
                                  isDark
                                      ? ConstantColors.light.withValues(
                                        alpha: 0.7,
                                      )
                                      : ConstantColors.dark.withValues(
                                        alpha: 0.7,
                                      ),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (user.verified)
              Container(
                margin: const EdgeInsets.only(left: 8),
                child: Icon(Icons.verified, color: Colors.blue, size: 16),
              ),
          ],
        ),
      ),
    );
  }
}
