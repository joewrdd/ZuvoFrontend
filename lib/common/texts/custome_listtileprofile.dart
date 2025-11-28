import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';

class CustomeListTileProfile extends StatelessWidget {
  const CustomeListTileProfile({
    super.key,
    required this.icon,
    required this.text,
    this.isTrash = false,
    this.onTap,
  });

  final IconData icon;
  final String text;
  final bool isTrash;

  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: isTrash ? ConstantColors.error : null),
          SizedBox(width: ConstantSizes.spaceBtwItems),
          Text(
            text,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w400,
              color: isTrash ? ConstantColors.error : null,
            ),
          ),
        ],
      ),
    );
  }
}
