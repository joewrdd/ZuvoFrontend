import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../exceptions/format_exceptions.dart';
import '../helpers/helper.dart';

class Formatter {
  static String formatDate(DateTime? date) {
    date ??= DateTime.now();
    return DateFormat('dd-MMM-yyyy').format(date);
  }

  static String formatCurrency(double amount) {
    return NumberFormat.currency(
      locale: 'en_US',
      symbol: '\$',
      decimalDigits: 2,
    ).format(amount);
  }

  static String formatPhoneNumber(String phoneNumber) {
    if (phoneNumber.length == 10) {
      return '(${phoneNumber.substring(0, 3)}) ${phoneNumber.substring(3, 6)} ${phoneNumber.substring(6)}';
    } else if (phoneNumber.length == 11) {
      return '(${phoneNumber.substring(0, 4)}) ${phoneNumber.substring(4, 7)} ${phoneNumber.substring(7)}';
    }
    throw CustomFormatException('Invalid phone number format.');
  }

  static String internationalFormatPhoneNumber(String phoneNumber) {
    var digitsOnly = phoneNumber.replaceAll(RegExp(r'\D'), '');

    String countryCode = '+${digitsOnly.substring(0, 2)}';
    digitsOnly = digitsOnly.substring(2);

    final formattedNumber = StringBuffer();
    formattedNumber.write('($countryCode) ');

    int i = 0;
    while (i < digitsOnly.length) {
      int groupLength = 2;
      if (i == 0 && countryCode == '+1') {
        groupLength = 3;
      }

      int end = i + groupLength;
      formattedNumber.write(digitsOnly.substring(i, end));

      if (end < digitsOnly.length) {
        formattedNumber.write(' ');
      }
      i = end;
    }

    return formattedNumber.toString();
  }

  static String formatCreditCardNumber(String cardNumber) {
    var digitsOnly = cardNumber.replaceAll(RegExp(r'\D'), '');

    var formattedNumber = StringBuffer();
    for (int i = 0; i < digitsOnly.length; i++) {
      if (i > 0 && i % 4 == 0) {
        formattedNumber.write(' ');
      }
      formattedNumber.write(digitsOnly[i]);
    }
    return formattedNumber.toString();
  }

  static String formatCreditCardExpiration(String expiration) {
    var digitsOnly = expiration.replaceAll(RegExp(r'\D'), '');

    if (digitsOnly.length == 4) {
      return '${digitsOnly.substring(0, 2)}/${digitsOnly.substring(2)}';
    }
    throw CustomFormatException('Invalid expiration date format.');
  }

  static String formatCreditCardCVV(String cvv) {
    var digitsOnly = cvv.replaceAll(RegExp(r'\D'), '');

    if (digitsOnly.length == 3) {
      return digitsOnly;
    }
    throw CustomFormatException('Invalid CVV format.');
  }

  static String formatCreditCardName(String name) {
    var lettersOnly = name.replaceAll(
      RegExp(r'[^a-zA-Z\s]', multiLine: true),
      '',
    );

    return lettersOnly.split(' ').map((word) => word.capitalize).join(' ');
  }

  static String dateToTimeAgo(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inSeconds < 60) {
      return '${difference.inSeconds} seconds ago';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hours ago';
    } else if (difference.inDays < 30) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays < 365) {
      return '${difference.inDays ~/ 30} months ago';
    } else {
      return '${difference.inDays ~/ 365} years ago';
    }
  }

  static String averageRating(List<double> ratings) {
    if (ratings.isEmpty) {
      return 'No ratings yet...';
    }
    final sum = ratings.reduce((a, b) => a + b);
    return (sum / ratings.length).toStringAsFixed(1);
  }

  // Notification Helpers
  static String getUsernameFromNotification(
    String message,
    String? relatedUsername,
  ) {
    if (relatedUsername != null && relatedUsername.isNotEmpty) {
      return relatedUsername.toLowerCase();
    }

    final parts = message.split(' ');
    if (parts.isNotEmpty) {
      return parts.first.toLowerCase();
    }

    return 'Unknown User';
  }

  static String getNotificationAction(String message) {
    if (message.contains('liked your post')) {
      return 'liked your post';
    } else if (message.contains('liked your comment')) {
      return 'liked your comment';
    } else if (message.contains('commented on your post')) {
      return 'commented:';
    } else if (message.contains('replied to your comment')) {
      return 'replied:';
    } else if (message.contains('started following you')) {
      return 'started following you';
    } else if (message.contains('wants to follow you')) {
      return 'wants to follow you';
    } else if (message.contains('accepted your follow request')) {
      return 'accepted your follow request';
    }

    return message;
  }

  static String? getPostImageFromMetadata(Map<String, dynamic>? metadata) {
    if (metadata == null) return null;

    final postMediaUrls = metadata['post_media_urls'];
    if (postMediaUrls != null &&
        postMediaUrls is List &&
        postMediaUrls.isNotEmpty) {
      final url = postMediaUrls[0] as String;
      return HelperFunctions.getValidImageUrl(url);
    }

    return null;
  }

  static String? getCommentPreviewFromMetadata(Map<String, dynamic>? metadata) {
    if (metadata == null) return null;

    final commentPreview = metadata['comment_preview'];
    final replyPreview = metadata['reply_preview'];

    final preview = commentPreview ?? replyPreview;
    if (preview != null && preview is String && preview.isNotEmpty) {
      return preview;
    }

    return null;
  }
}
