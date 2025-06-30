class OPlatformException implements Exception {
  final String code;

  OPlatformException(this.code);

  String get message {
    switch (code) {
      case 'INVALID_LOGIN_CREDENTIALS':
        return 'Invalid login credentials. Please check your email and password.';
      case 'too-many-requests':
        return 'Too many requests. Please try again later.';
      case 'invalid-argument':
        return 'Invalid argument provided. Please check your input and try again.';
      case 'operation-not-allowed':
        return 'This operation is not allowed. Please contact support if you believe this is an error.';
      case 'network_error':
        return 'Network error occurred. Please check your internet connection.';
      case 'timeout':
        return 'The request timed out. Please try again later.';
      case 'unknown':
        return 'An unknown error occurred. Please try again later.';
      default:
        return 'An unexpected error occurred: $code';
    }
  }
}
