class OFormatException implements Exception {
  final String message;

  const OFormatException([
    this.message =
        'An unexpected format error occurred. Please check your input.',
  ]);

  factory OFormatException.fromMessage(String message) {
    return OFormatException(message);
  }

  String get formattedMessage => message;

  factory OFormatException.fromCode(String code) {
    switch (code) {
      case 'invalid-email-format':
        return const OFormatException(
          'The email format is invalid. Please enter a valid email address.',
        );
      case 'invalid-phone-number-format':
        return const OFormatException(
          'The phone number format is invalid. Please enter a valid phone number.',
        );
      case 'invalid-date-format':
        return const OFormatException(
          'The date format is invalid. Please enter a valid date.',
        );
      case 'invalid-url-format':
        return const OFormatException(
          'The URL format is invalid. Please enter a valid URL.',
        );
      case 'invalid-credit-card-format':
        return const OFormatException(
          'The credit card format is invalid. Please enter a valid credit card number.',
        );
      case 'invalid-numeric-format':
        return const OFormatException(
          'The numeric format is invalid. Please enter a valid number.',
        );
      default:
        return OFormatException(
          'An unexpected format error occurred. Please check your input.',
        );
    }
  }
}
