class Validator {
  // VALIDATE EMAIL
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email address';
    }
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return !regex.hasMatch(value) ? 'Enter a valid email address' : null;
  }

  // VALIDATE PASSWORD
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    } else if (value.length < 8) {
      return "Password must be at least 8 characters long";
    } else if (!RegExp(r'(?=.*[A-Z])').hasMatch(value)) {
      return 'Password must contain at least one uppercase letter';
    } else if (!RegExp(r'(?=.*[a-z])').hasMatch(value)) {
      return 'Password must contain at least one lowercase letter';
    } else if (!RegExp(r'(?=.*[0-9])').hasMatch(value)) {
      return 'Password must contain at least one number';
    } else if (!RegExp(
      r'(?=.*[~`!@#$%^&*()\-_+={}\[\]|\\:;"\<>,./?])',
    ).hasMatch(value)) {
      return 'Password must contain at least one special character';
    }
    return null;
  }

  static String? validateFullName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Please enter your full name";
    }
    if (!RegExp(r'^[a-zA-Z\s]{2,50}$').hasMatch(value.trim())) {
      return "Full name must contain only letters and spaces (2-50 characters)";
    }
    return null;
  }

  // VALIDATE CONTACT NUMBER
  static String? validateContactNo(String? value) {
    if (value!.isEmpty || value.length < 10 || value.length > 20) {
      return "Please enter valid contact no";
    }
    return null;
  }

  // VALIDATE CONFIRM PASSWORD
  static String? validateConfirmPassword({
    required String? value,
    required String valController,
  }) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != valController) {
      return 'Passwords do not match';
    }
    return null;
  }

  // VALIDATE OTP
  static String? validateOtp(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter OTP';
    } else if (value.length != 4) {
      return 'OTP must be 4 digits';
    } else if (!RegExp(r'^\d{4}$').hasMatch(value)) {
      return 'OTP must contain only numbers';
    }
    return null;
  }

  // VALIDATE NULL VALUE
  static String? nullValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Field cannot be empty";
    }
    return null;
  }
}
