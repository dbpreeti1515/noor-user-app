import 'package:seer_app/core/l10n/l10n_service.dart';

class Validator {
  // VALIDATE EMAIL
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return L10n.tr.vtrEnterEmail;
    }
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return !regex.hasMatch(value) ? L10n.tr.vtrInvalidEmail : null;
  }

  // VALIDATE PASSWORD
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return L10n.tr.vtrPasswordRequired;
    } else if (value.length < 8) {
      return L10n.tr.vtrPasswordTooShort;
    } else if (!RegExp(r'(?=.*[A-Z])').hasMatch(value)) {
      return L10n.tr.vtrPasswordUppercase;
    } else if (!RegExp(r'(?=.*[a-z])').hasMatch(value)) {
      return L10n.tr.vtrPasswordLowercase;
    } else if (!RegExp(r'(?=.*[0-9])').hasMatch(value)) {
      return L10n.tr.vtrPasswordNumber;
    } else if (!RegExp(
      r'(?=.*[~`!@#$%^&*()\-_+={}\[\]|\\:;"\<>,./?])',
    ).hasMatch(value)) {
      return L10n.tr.vtrPasswordSpecial;
    }
    return null;
  }

  static String? validateFullName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.vtrEnterFullName;
    }
    if (!RegExp(r'^[a-zA-Z\s]{2,50}$').hasMatch(value.trim())) {
      return L10n.tr.vtrInvalidFullName;
    }
    return null;
  }

  // VALIDATE CONTACT NUMBER
  static String? validateContactNo(String? value) {
    if (value!.isEmpty || value.length < 10 || value.length > 20) {
      return L10n.tr.vtrInvalidContact;
    }
    return null;
  }

  // VALIDATE CONFIRM PASSWORD
  static String? validateConfirmPassword({
    required String? value,
    required String valController,
  }) {
    if (value == null || value.isEmpty) {
      return L10n.tr.vtrConfirmPasswordRequired;
    }
    if (value != valController) {
      return L10n.tr.vtrPasswordsDoNotMatch;
    }
    return null;
  }

  // VALIDATE OTP
  static String? validateOtp(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.vtrEnterOtp;
    } else if (value.length != 4) {
      return L10n.tr.vtrOtpLength;
    } else if (!RegExp(r'^\d{4}$').hasMatch(value)) {
      return L10n.tr.vtrOtpInvalid;
    }
    return null;
  }

  // VALIDATE NULL VALUE
  static String? nullValidator(String? value) {
    if (value == null || value.isEmpty) {
      return L10n.tr.vtrFieldRequired;
    }
    return null;
  }

  static String? helpSupport(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.vtrMsgRequired;
    }

    if (value.trim().length < 10) {
      return L10n.tr.vtrMin10Characters;
    }

    return null;
  }
}
