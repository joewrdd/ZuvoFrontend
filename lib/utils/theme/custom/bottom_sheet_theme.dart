import 'package:flutter/material.dart';
import '../../constants/colors.dart';

class CustomBottomSheetTheme {
  CustomBottomSheetTheme._();

  static BottomSheetThemeData lightBottomSheetTheme = BottomSheetThemeData(
    showDragHandle: true,
    dragHandleColor: ConstantColors.fourthDark.withValues(alpha: 0.6),
    dragHandleSize: const Size(34, 2.2),
    backgroundColor: ConstantColors.white,
    modalBackgroundColor: ConstantColors.white,
    constraints: const BoxConstraints(minWidth: double.infinity),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  );

  static BottomSheetThemeData darkBottomSheetTheme = BottomSheetThemeData(
    showDragHandle: true,
    dragHandleColor: ConstantColors.fourthLight.withValues(alpha: 0.6),
    dragHandleSize: const Size(34, 2.2),
    backgroundColor: ConstantColors.black,
    modalBackgroundColor: ConstantColors.black,
    constraints: const BoxConstraints(minWidth: double.infinity),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  );
}
