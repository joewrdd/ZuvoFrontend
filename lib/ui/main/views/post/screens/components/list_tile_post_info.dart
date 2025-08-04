import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class ListTilePostInfo extends StatelessWidget {
  const ListTilePostInfo({
    super.key,
    required this.title,
    this.subtitle,
    required this.icon,
    required this.trailingIcon,
    this.isTrailingTextIcon = false,
    this.isSwitch = false,
    this.trailingText,
    this.onTap,
  });

  final String title;
  final String? subtitle;
  final IconData icon;
  final IconData trailingIcon;
  final String? trailingText;
  final bool isTrailingTextIcon;
  final bool isSwitch;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return ListTile(
      splashColor: Colors.transparent,
      hoverColor: Colors.transparent,
      focusColor: Colors.transparent,
      onTap: onTap,
      minTileHeight: 45,
      contentPadding: EdgeInsets.zero,
      leading: Icon(
        icon,
        color: isDark ? ConstantColors.light : ConstantColors.dark,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 13,
          fontFamily: 'SFProDisplay',
          fontWeight: FontWeight.w400,
        ),
      ),
      subtitle:
          subtitle != null
              ? Text(
                subtitle!,
                maxLines: 5,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 10,
                  fontFamily: 'SFProDisplay',
                  fontWeight: FontWeight.w400,

                  color:
                      isDark
                          ? ConstantColors.light.withValues(alpha: 0.55)
                          : ConstantColors.dark.withValues(alpha: 0.55),
                ),
              )
              : null,
      trailing: conditionalListTile(
        title: title,
        icon: icon,
        trailingIcon: trailingIcon,
        isSwitch: isSwitch,
        isTrailingTextIcon: isTrailingTextIcon,
        isDark: isDark,
        trailingText: trailingText ?? '',
        onTap: onTap,
      ),
    );
  }
}

Widget conditionalListTile({
  required String title,
  required IconData icon,
  required IconData trailingIcon,
  required bool isSwitch,
  required bool isTrailingTextIcon,
  required VoidCallback? onTap,
  required bool isDark,
  required String trailingText,
}) {
  if (isSwitch) {
    return Switch(
      value: false,
      onChanged: (value) {},
      activeColor: isDark ? ConstantColors.dark : ConstantColors.light,
      activeTrackColor:
          isDark ? ConstantColors.primary : ConstantColors.primary,
      inactiveThumbColor: isDark ? ConstantColors.light : ConstantColors.dark,
      inactiveTrackColor: isDark ? ConstantColors.dark : ConstantColors.light,
    );
  } else if (isTrailingTextIcon) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          trailingText,
          style: TextStyle(
            fontSize: 12,
            fontFamily: 'SFProDisplay',
            fontWeight: FontWeight.w400,
            color:
                isDark
                    ? ConstantColors.light.withValues(alpha: 0.55)
                    : ConstantColors.dark.withValues(alpha: 0.55),
          ),
        ),
        SizedBox(width: ConstantSizes.spaceBtwItemsSmall),
        Icon(
          trailingIcon,
          color:
              isDark
                  ? ConstantColors.light.withValues(alpha: 0.55)
                  : ConstantColors.dark.withValues(alpha: 0.55),
        ),
      ],
    );
  } else {
    return Icon(
      trailingIcon,
      color:
          isDark
              ? ConstantColors.light.withValues(alpha: 0.55)
              : ConstantColors.dark.withValues(alpha: 0.55),
    );
  }
}
