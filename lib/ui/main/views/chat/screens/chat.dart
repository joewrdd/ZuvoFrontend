import 'package:flutter/material.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import 'package:zuvo/utils/constants/colors.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: isDark ? ConstantColors.dark : ConstantColors.light,
      body: Center(child: Column(children: [Text('Chat')])),
    );
  }
}
