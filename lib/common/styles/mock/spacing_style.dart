import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/sizes.dart';

class SpacingStyle {
  static const EdgeInsetsGeometry paddingWithAppBarHeight = EdgeInsets.only(
    top: ConstantSizes.appBarHeight,
    left: ConstantSizes.defaultSpace,
    bottom: ConstantSizes.defaultSpace,
    right: ConstantSizes.defaultSpace,
  );
}
