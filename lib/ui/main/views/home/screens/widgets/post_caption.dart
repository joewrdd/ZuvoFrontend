import 'package:flutter/material.dart';
import 'package:zuvo/ui/main/views/post/models/post_model.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class PostCaptionWidget extends StatefulWidget {
  final PostModel post;

  const PostCaptionWidget({super.key, required this.post});

  @override
  State<PostCaptionWidget> createState() => _PostCaptionWidgetState();
}

class _PostCaptionWidgetState extends State<PostCaptionWidget> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: () {
        setState(() {
          isExpanded = !isExpanded;
        });
      },
      child: RichText(
        maxLines: isExpanded ? null : 1,
        overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
        text: TextSpan(
          style: TextStyle(
            fontSize: 10.5,
            fontFamily: 'SFProDisplay',
            color: isDark ? ConstantColors.light : ConstantColors.dark,
          ),
          children: [
            TextSpan(
              text: widget.post.user?.username ?? 'Unknown User',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const TextSpan(text: ' '),
            TextSpan(
              text: widget.post.content,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
