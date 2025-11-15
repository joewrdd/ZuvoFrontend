import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/constants/colors.dart';

class UserProfileButtons extends StatelessWidget {
  const UserProfileButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: ConstantSizes.sm,
        right: ConstantSizes.sm,
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: ConstantColors.fourthDark,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  'Edit profile',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: ConstantColors.textWhite,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: ConstantSizes.spaceBtwItems / 2),
          Expanded(
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: ConstantColors.fourthDark,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  'Share profile',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: ConstantColors.textWhite,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
