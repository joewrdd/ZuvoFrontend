import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

import 'package:zuvo/ui/main/views/avatar/models/avatar_model.dart';
import 'package:zuvo/ui/main/views/avatar/screens/avatar_buy_details_screen.dart';

class AvatarDisplayContainerWidget extends StatelessWidget {
  const AvatarDisplayContainerWidget({
    super.key,
    required this.title,
    required this.avatars,
  });
  final String title;
  final List<AvatarModel> avatars;
  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);

    if (avatars.isEmpty) {
      return Center(
        child: Text(
          'No Data Found',
          style: TextStyle(
            color: isDark ? ConstantColors.white : ConstantColors.black,
            fontSize: 13.5,
            fontWeight: FontWeight.w200,
            letterSpacing: -0.5,
          ),
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color:
                    isDark
                        ? ConstantColors.white.withValues(alpha: 0.9)
                        : ConstantColors.black,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10.5),
              child: Text(
                'See all',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                  color:
                      isDark
                          ? ConstantColors.white.withValues(alpha: 0.5)
                          : ConstantColors.black.withValues(alpha: 0.5),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: ConstantSizes.sm),
        SizedBox(
          height: 300,
          width: double.infinity,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: avatars.length,
            separatorBuilder:
                (context, index) => SizedBox(width: ConstantSizes.sm),
            shrinkWrap: true,
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              final avatar = avatars[index];
              final path =
                  'assets/${avatar.imageUrl.replaceFirst(RegExp(r'^/+'), '')}';
              final String containerPath =
                  'assets/${avatar.containerImageUrl.replaceFirst(RegExp(r'^/+'), '')}';

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 140,
                    height: 200,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(containerPath),
                        fit: BoxFit.contain,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 5),
                        if (avatar.avatarType == 'normal') SizedBox(height: 12),
                        if (avatar.avatarType != 'normal') ...[
                          IntrinsicWidth(
                            child: Container(
                              margin: const EdgeInsets.only(top: 8, left: 10),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 1,
                              ),
                              height: 17,
                              decoration: BoxDecoration(
                                color:
                                    isDark
                                        ? ConstantColors.darkBlack
                                        : ConstantColors.light,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                avatarTypeText(avatar.avatarType),
                                maxLines: 1,
                                overflow: TextOverflow.visible,
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  color:
                                      isDark
                                          ? ConstantColors.white
                                          : ConstantColors.black,
                                ),
                              ),
                            ),
                          ),
                        ],
                        Center(
                          child: Image.asset(
                            path,
                            width: 170,
                            height: 170,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: ConstantSizes.sm / 2),
                  Text(
                    avatar.name,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color:
                          isDark ? ConstantColors.white : ConstantColors.black,
                    ),
                  ),
                  Text(
                    '${avatar.available} of ${avatar.total} available',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color:
                          isDark
                              ? ConstantColors.white.withValues(alpha: 0.5)
                              : ConstantColors.black.withValues(alpha: 0.5),
                    ),
                  ),
                  SizedBox(height: ConstantSizes.sm / 1.3),
                  IntrinsicWidth(
                    child: GestureDetector(
                      onTap: () {
                        Get.to(() => AvatarBuyDetailsScreen(avatar: avatar));
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 0,
                        ),
                        height: 24,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(
                            255,
                            235,
                            248,
                            255,
                          ).withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(
                            color: ConstantColors.primary.withValues(alpha: 0.3),
                            width: 1,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '\$ ${avatar.price}',
                            maxLines: 1,
                            overflow: TextOverflow.visible,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.bold,
                              color: ConstantColors.primary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

String avatarTypeText(String avatarType) {
  switch (avatarType) {
    case 'limited':
      return '💎 LIMITED';
    case 'hot':
      return '🔥 HOT';
    case 'normal':
      return '';
    case 'almost_gone':
      return '⏳ ALMOST GONE';
    default:
      return avatarType;
  }
}
