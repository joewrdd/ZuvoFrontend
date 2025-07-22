class CustomFormatException implements Exception {
  final String message;

  CustomFormatException([
    this.message =
        'An unexpected format error occurred. Please check your input.',
  ]);

  factory CustomFormatException.fromMessage(String message) {
    return CustomFormatException(message);
  }

  String get formattedMessage => message;

  factory CustomFormatException.fromCode(String code) {
    switch (code) {
      case 'invalid-email-format':
        return CustomFormatException(
          'The email address format is invalid. Please enter a valid email.',
        );
      case 'invalid-phone-number-format':
        return CustomFormatException(
          'The provided phone number format is invalid. Please enter a valid number.',
        );
      case 'invalid-date-format':
        return CustomFormatException(
          'The date format is invalid. Please enter a valid date.',
        );
      case 'invalid-url-format':
        return CustomFormatException(
          'The URL format is invalid. Please enter a valid URL.',
        );
      case 'invalid-credit-card-format':
        return CustomFormatException(
          'The credit card format is invalid. Please enter a valid credit card number.',
        );
      case 'invalid-numeric-format':
        return CustomFormatException(
          'The input should be a valid numeric format.',
        );
      case 'invalid-string-format':
        return CustomFormatException(
          'The input should be a valid string format.',
        );
      case 'invalid-boolean-format':
        return CustomFormatException(
          'The input should be a valid boolean format.',
        );
      case 'invalid-list-format':
        return CustomFormatException(
          'The input should be a valid list format.',
        );
      case 'invalid-map-format':
        return CustomFormatException('The input should be a valid map format.');
      case 'invalid-object-format':
        return CustomFormatException(
          'The input should be a valid object format.',
        );
      case 'invalid-array-format':
        return CustomFormatException(
          'The input should be a valid array format.',
        );
      case 'invalid-enum-format':
        return CustomFormatException(
          'The input should be a valid enum format.',
        );
      case 'invalid-color-format':
        return CustomFormatException(
          'The input should be a valid color format.',
        );
      case 'invalid-image-format':
        return CustomFormatException(
          'The input should be a valid image format.',
        );
      case 'invalid-file-format':
        return CustomFormatException(
          'The input should be a valid file format.',
        );
      case 'invalid-video-format':
        return CustomFormatException(
          'The input should be a valid video format.',
        );
      case 'invalid-audio-format':
        return CustomFormatException(
          'The input should be a valid audio format.',
        );
      default:
        return CustomFormatException(
          'An unexpected format error occurred. Please check your input.',
        );
    }
  }
}
