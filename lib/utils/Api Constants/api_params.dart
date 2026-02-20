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
  final String categoryId = "categoryId";
  final String subCategoryId = "subCategoryId";

  final String businessEmail = "businessEmail";
  final String dateOfBirth = "dateOfBirth";
  final String bussinessShopName = "bussinessShopName";
  final String bussinessType = "bussinessType";
  final String vatRegistrationNumber = "vatRegistrationNumber";
  final String city = "city";
  final String street = "street";
  final String postalCode = "postalCode";
  final String bussinessPhoneNumber = "bussinessPhoneNumber";
  final String nationalId = "nationalId";
  final String taxIdentificationNumber = "taxIdentificationNumber";
  final String businessLogo = "businessLogo";
  final String nationalIdImage = "nationalIdImage";

  final String name = "name";
  final String description = "description";
  final String category = "category";
  final String subCategory = "subCategory";
  final String price = "price";
  final String productImages = "productImages";
  final String oldImages = "oldImages";
  final String inStock = "inStock";
}

class ApiHeaders {
  static const String contentType = "application/json";
  static const String accept = "application/json";
  static const String authorization = "Authorization";
  static const String authorizationBearer = "Bearer";
}
