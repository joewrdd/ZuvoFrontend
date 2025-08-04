import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class ListTilePostInfo extends StatelessWidget {
  const ListTilePostInfo({
    super.key,
    required this.title,
    this.subtitle,
    required this.icon,
    required this.trailingIcon,
    this.isAI = false,
    this.onTap,
  });

  final String title;
  final String? subtitle;
  final IconData icon;
  final IconData trailingIcon;
  final bool isAI;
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
      trailing:
          isAI
              ? Switch(
                value: false,
                onChanged: (value) {},
                activeColor: ConstantColors.light,
                activeTrackColor: ConstantColors.primary,
                inactiveThumbColor: ConstantColors.light,
                inactiveTrackColor: ConstantColors.dark,
              )
              : Icon(
                trailingIcon,
                color:
                    isDark
                        ? ConstantColors.light.withValues(alpha: 0.55)
                        : ConstantColors.dark.withValues(alpha: 0.55),
              ),
    );
  }
}
