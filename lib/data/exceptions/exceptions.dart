import 'package:seer_app/core/l10n/l10n_service.dart';

/// Exception class for handling various errors.
class AppExceptions implements Exception {
  /// The associated error message.
  final String message;

  /// Default constructor with a generic error message.
  AppExceptions([String? message]) : message = message ?? L10n.tr.errUnexpected;

  /// Create an authentication exception from a Firebase authentication exception code.
  factory AppExceptions.fromCode(String code) {
    switch (code) {
      case 'email-already-in-use':
        return AppExceptions(L10n.tr.errEmailInUse);
      case 'invalid-email':
        return AppExceptions(L10n.tr.errInvalidEmail);
      case 'weak-password':
        return AppExceptions(L10n.tr.errWeakPassword);
      case 'user-disabled':
        return AppExceptions(L10n.tr.errUserDisabled);
      case 'user-not-found':
        return AppExceptions(L10n.tr.errUserNotFound);
      case 'wrong-password':
        return AppExceptions(L10n.tr.errWrongPassword);
      case 'INVALID_LOGIN_CREDENTIALS':
        return AppExceptions(L10n.tr.errUserNotFound);
      case 'too-many-requests':
        return AppExceptions(L10n.tr.errTooManyRequests);
      case 'invalid-argument':
        return AppExceptions(L10n.tr.errInvalidRequest);
      case 'invalid-password':
        return AppExceptions(L10n.tr.errWrongPassword);
      case 'invalid-phone-number':
        return AppExceptions(L10n.tr.vtrInvalidContact);
      case 'operation-not-allowed':
        return AppExceptions(L10n.tr.errUnauthorized);
      case 'session-cookie-expired':
        return AppExceptions(L10n.tr.errTimeout);
      case 'uid-already-exists':
        return AppExceptions(L10n.tr.errUnexpected);
      case 'sign_in_failed':
        return AppExceptions(L10n.tr.errSignInFailed);
      case 'network-request-failed':
        return AppExceptions(L10n.tr.errNoInternet);
      case 'internal-error':
        return AppExceptions(L10n.tr.errInternalServer);
      case 'invalid-verification-code':
        return AppExceptions(L10n.tr.errInvalidVerificationCode);
      case 'invalid-verification-id':
        return AppExceptions(L10n.tr.errInvalidVerificationCode);
      case 'quota-exceeded':
        return AppExceptions(L10n.tr.errQuotaExceeded);
      default:
        return AppExceptions();
    }
  }
}
