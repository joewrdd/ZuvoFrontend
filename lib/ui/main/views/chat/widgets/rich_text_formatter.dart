import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../../routes/routes.dart';

class RichTextFormatter extends StatelessWidget {
  final String text;
  final TextStyle baseStyle;
  final bool isDark;

  const RichTextFormatter({
    super.key,
    required this.text,
    required this.baseStyle,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(text: _buildFormattedText(), softWrap: true);
  }

  TextSpan _buildFormattedText() {
    String cleanedText = _cleanText(text);
    final List<TextSpan> spans = [];
    final RegExp pattern = RegExp(
      r'@(\w+)|\*{1,2}([^*]+)\*{1,2}',
    );

    int lastIndex = 0;

    for (final Match match in pattern.allMatches(cleanedText)) {
      if (match.start > lastIndex) {
        spans.add(
          TextSpan(
            text: cleanedText.substring(lastIndex, match.start),
            style: baseStyle,
          ),
        );
      }

      final String? username = match.group(1);
      final String? boldText = match.group(2);

      if (username != null) {
        // Handle @username mentions (tappable, blue)
        spans.add(
          TextSpan(
            text: '@$username',
            style: baseStyle.copyWith(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
            ),
            recognizer: _createTapRecognizer(username),
          ),
        );
      } else if (boldText != null) {
        // Handle regular bold text (not tappable)
        spans.add(
          TextSpan(
            text: boldText,
            style: baseStyle.copyWith(fontWeight: FontWeight.bold),
          ),
        );
      }

      lastIndex = match.end;
    }

    if (lastIndex < cleanedText.length) {
      spans.add(TextSpan(text: cleanedText.substring(lastIndex), style: baseStyle));
    }

    return TextSpan(children: spans);
  }

  String _cleanText(String input) {
    return input
        .replaceAll('"', '')
        .replaceAll(RegExp(r'-+'), '');
  }

  TapGestureRecognizer? _createTapRecognizer(String username) {
    return TapGestureRecognizer()
      ..onTap = () {
        Get.toNamed(
          CustomRoutes.searchedProfile,
          parameters: {'username': username},
        );
      };
  }
}
