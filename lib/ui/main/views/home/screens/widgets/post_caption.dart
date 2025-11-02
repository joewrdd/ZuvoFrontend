import 'package:flutter/material.dart';
import 'package:zuvo/ui/main/views/post/models/post_model.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class PostCaptionWidget extends StatelessWidget {
  final PostModel post;
  
  const PostCaptionWidget({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          post.user?.username ?? 'Unknown User',
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
            fontFamily: 'SFProDisplay',
            color: isDark ? ConstantColors.light : ConstantColors.dark,
          ),
        ),
        const SizedBox(width: 2.5),
        Expanded(
          child: Text(
            post.content,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w500,
              fontFamily: 'SFProDisplay',
              color: isDark ? ConstantColors.light : ConstantColors.dark,
            ),
          ),
        ),
      ],
    );
  }
}
