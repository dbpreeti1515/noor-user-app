import 'package:seer_app/core/l10n/l10n_service.dart';

// class PlatformExceptionHandler {
//   static String handlePlatformException(PlatformException e) {
//     return 'Platform Error: ${e.message}';
//   }
// }

/// Exception class for handling various platform-related errors.
class PlatformExceptionHandler implements Exception {
  final String code;
  PlatformExceptionHandler(this.code);

  String get message {
    switch (code) {
      case 'INVALID_LOGIN_CREDENTIALS':
        return L10n.tr.errUserNotFound;
      case 'too-many-requests':
        return L10n.tr.errTooManyRequests;
      case 'invalid-argument':
        return L10n.tr.errPlatformInvalidArgument;
      case 'invalid-password':
        return L10n.tr.errWrongPassword;
      case 'invalid-phone-number':
        return L10n.tr.vtrInvalidContact;
      case 'operation-not-allowed':
        return L10n.tr.errPlatformOperationNotAllowed;
      case 'session-cookie-expired':
        return L10n.tr.errPlatformSessionExpired;
      case 'uid-already-exists':
        return L10n.tr.errPlatformUidExists;
      case 'sign_in_failed':
        return L10n.tr.errSignInFailed;
      case 'network-request-failed':
        return L10n.tr.errNoInternet;
      case 'internal-error':
        return L10n.tr.errInternalServer;
      case 'invalid-verification-code':
        return L10n.tr.errInvalidVerificationCode;
      case 'invalid-verification-id':
        return L10n.tr.errInvalidVerificationCode;
      case 'quota-exceeded':
        return L10n.tr.errQuotaExceeded;
      // Add more cases as needed...
      default:
        return L10n.tr.errUnexpected;
    }
  }
}
