class OFirebaseException implements Exception {
  final String code;

  OFirebaseException(this.code);

  String get message {
    switch (code) {
      case 'unknown':
        return 'An unknown error occurred. Please try again later.';
      case 'invalid-custom-token':
        return 'The custom token format is incorrect. Please check the token and try again.';
      case 'custom-token-mismatch':
        return 'The custom token does not match the expected format. Please check the token.';
      case 'user-disabled':
        return 'The user account has been disabled. Please contact support.';
      default:
        return 'An unknown error occurred. Please try again later.';
    }
  }
}
