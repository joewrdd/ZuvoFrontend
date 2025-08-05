import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/colors.dart';

class CustomShadowStyle {
  static final verticalProductShadow = BoxShadow(
    color: ConstantColors.darkGrey.withValues(alpha: 0.1),
    blurRadius: 50,
    spreadRadius: 7,
    offset: const Offset(0, 2),
  );

  static final horizontalProductShadow = BoxShadow(
    color: ConstantColors.darkGrey.withValues(alpha: 0.1),
    blurRadius: 50,
    spreadRadius: 7,
    offset: const Offset(0, 2),
  );
}
