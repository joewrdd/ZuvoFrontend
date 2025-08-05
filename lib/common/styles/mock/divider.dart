import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/colors.dart';

class CustomDivider extends StatelessWidget {
  const CustomDivider({super.key, this.color});

  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color ?? ConstantColors.darkerGrey.withValues(alpha: 0.7),
      height: 1.0,
    );
  }
}
