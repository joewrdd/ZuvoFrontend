import 'package:flutter/material.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/utils/constants/colors.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
      body: Center(child: Text('Search')),
    );
  }
}
