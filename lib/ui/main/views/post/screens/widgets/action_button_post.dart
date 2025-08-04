import 'package:flutter/material.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class ActionButtonPost extends StatelessWidget {
  const ActionButtonPost({
    super.key,
    required this.text,
    required this.isSelected,
  });

  final String text;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Text(
      text,
      style: TextStyle(
        color:
            isSelected ? (isDark ? Colors.white : Colors.black) : Colors.grey,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        fontFamily: 'SFProDisplay',
      ),
    );
  }
}
