import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../exceptions/format_exceptions.dart';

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
}
