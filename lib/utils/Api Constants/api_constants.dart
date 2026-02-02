class ApiConstants {
  const ApiConstants._();
  static final baseUrls = _BaseUrls();
  static final endPoints = ApiEndPoints();
}

class _BaseUrls {
  const _BaseUrls();
  final String url = "https://seer-api-abdallah-noor.onrender.com/api/v1/";
}

class ApiEndPoints {
  const ApiEndPoints();
  final String loginEndpoint = "users/auth/login";
  final String registerEndpoint = "users/auth/register";
  final String forgotPasswordEndpoint = "users/auth/forgot-password";
  final String verifyOtpEndpoint = "users/auth/verify-otp";
  final String resetPasswordEndpoint = "users/auth/reset-password";
  final String resendOtp = "users/auth/send-otp";

  // Profile Section
  final String getCurrentUser = "/users/me";
  final String updatePassword = "/users/update-password";
  final String getNotificationSettings = "/users/notifications";
}
