import 'package:zuvo/common/shapes/custom_rounded_img.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class SettingsMenuTile extends StatelessWidget {
  const SettingsMenuTile({
    super.key,
    required this.text,
    this.subText,
    required this.image,
    this.navigationButton = true,
    this.isIcon = false,
    this.icon,
    this.onTap,
    this.backgroundColor = Colors.transparent,
    this.isImage = false,
    this.nbrCount = '',
  });

  final String text;
  final String? subText;
  final String image;
  final bool navigationButton;
  final bool isIcon;
  final IconData? icon;
  final void Function()? onTap;
  final Color? backgroundColor;
  final bool isImage;
  final String nbrCount;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: Column(
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 10),
                      child: Text(
                        text,
                        style: TextStyle(
                          fontSize: 11.5,
                          color: ConstantColors.thirdly,
                          fontFamily: 'SFProDisplay',
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                  ],
                ),
                const Spacer(),
                Row(
                  children: [
                    if (!isImage && text != 'Agents')
                      Text(
                        subText ?? '',
                        style: TextStyle(
                          fontSize: 10,
                          color: ConstantColors.thirdly.withValues(alpha: 0.7),
                          fontFamily: 'SFProDisplay',
                        ),
                      ),
                    if (isImage && text != 'Agents' && text != 'Members')
                      CustomRoundedImg(
                        width: 20,
                        height: 20,
                        isSvg: false,
                        isIcon: isIcon,
                        imageUrl: image,
                      ),
                    if (text == 'Agents' || text == 'Members')
                      Row(
                        children: [
                          CustomRoundedImg(
                            width: 20,
                            height: 20,
                            isSvg: false,
                            isIcon: isIcon,
                            imageUrl: image,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            nbrCount,
                            style: TextStyle(
                              color: ConstantColors.thirdly,
                              fontSize: 9,
                            ),
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ],
                      ),
                    const SizedBox(width: 3),
                    navigationButton
                        ? Icon(
                          LucideIcons.chevronRight,
                          color: ConstantColors.thirdly,
                          size: 19,
                        )
                        : const SizedBox.shrink(),
                    const SizedBox(width: 16),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            Divider(
              color: ConstantColors.thirdly.withValues(alpha: 0.2),
              height: 0.1,
              indent: 10,
              endIndent: 10,
            ),
          ],
        ),
      ),
    );
  }
}
