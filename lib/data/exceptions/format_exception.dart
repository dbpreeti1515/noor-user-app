import 'package:seer_app/core/l10n/l10n_service.dart';

/// Custom exception class to handle various format-related errors.
class FormatExceptionHandler implements Exception {
  /// The associated error message.
  final String message;

  /// Default constructor with a generic error message.
  const FormatExceptionHandler([this.message = ""]);

  String get defaultMessage => L10n.tr.errUnexpectedFormat;

  /// Create a format exception from a specific error message.
  factory FormatExceptionHandler.fromMessage(String message) {
    return FormatExceptionHandler(message);
  }

  /// Get the corresponding error message.
  String get formattedMessage => message;

  /// Create a format exception from a specific error code.
  factory FormatExceptionHandler.fromCode(String code) {
    switch (code) {
      case 'invalid-email-format':
        return FormatExceptionHandler(L10n.tr.errInvalidEmail);
      case 'invalid-phone-number-format':
        return FormatExceptionHandler(L10n.tr.vtrInvalidContact);
      case 'invalid-date-format':
        return FormatExceptionHandler(L10n.tr.errInvalidDateFormat);
      case 'invalid-url-format':
        return FormatExceptionHandler(L10n.tr.errInvalidUrlFormat);
      case 'invalid-credit-card-format':
        return FormatExceptionHandler(L10n.tr.errInvalidCreditCardFormat);
      case 'invalid-numeric-format':
        return FormatExceptionHandler(L10n.tr.errInvalidNumericFormat);
      // Add more cases as needed...
      default:
        return FormatExceptionHandler(L10n.tr.errUnexpectedFormat);
    }
  }

  @override
  String toString() => message.isEmpty ? defaultMessage : message;
}
