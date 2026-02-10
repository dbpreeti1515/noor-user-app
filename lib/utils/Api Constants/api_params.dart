class ApiParams {
  ApiParams._(); // private constructor

  static const key = _Key();
}

class _Key {
  const _Key();
  final String email = "email";
  final String password = "password";
  final String token = "token";
  final String otp = "otp";
  final String phoneNumber = "phoneNumber";
  final String passwordConfirmation = "password_confirmation";

  final String fullName = "fullName";
  final String role = "role";
  final String termsAndConditions = "termsAndConditions";
  final String search = "search";

  // --------- Prashant--------
  final String profilePicture = "profilePicture";
  final String currentPassword = "currentPassword";
  final String newPassword = "newPassword";
  final String allNotification = "allNotifications";
  final String chatNotification = "chatNotifications";
  final String message = "message";
  final String page = "page";
  final String limit = "limit";
  final String categoryId = "category";
}

class ApiHeaders {
  static const String contentType = "application/json";
  static const String accept = "application/json";
  static const String authorization = "Authorization";
  static const String authorizationBearer = "Bearer";
}
