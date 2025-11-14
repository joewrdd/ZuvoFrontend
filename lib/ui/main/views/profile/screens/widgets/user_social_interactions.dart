import 'package:flutter/material.dart';

class UserSocialInteractions extends StatelessWidget {
  const UserSocialInteractions({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text('User Social Interactions'),
    );
  }
}
