import 'package:flutter/material.dart';
import 'package:zuvo/ui/main/views/home/screens/widgets/home_appbar.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/utils/constants/colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
      appBar: HomeAppBar(),
      body: Center(child: Text('Home')),
    );
  }
}
