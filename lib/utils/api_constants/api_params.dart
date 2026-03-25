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
  final String termsAndConditionsSlug = "terms-and-conditions";
  final String privacyPolicySlug = "privacy";
  final String refundPolicySlug = "refund-policy";
  final String search = "search";
  final String deviceToken = "deviceToken";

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
  final String businessShopName = "businessShopName";
  final String businessType = "businessType";
  final String vatRegistrationNumber = "vatRegistrationNumber";
  final String city = "city";
  final String street = "street";
  final String postalCode = "postalCode";
  final String businessPhoneNumber = "businessPhoneNumber";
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
  final String productId = "productId";

  //-----------Create Trip Keys----------------
  final String truck = "truck";
  // final String description = "description";
  final String currency = "currency";
  final String totalDistance = "totalDistance";
  final String bidAmount = "bidAmount";
  final String pickupLocation = "pickupLocation";
  final String deliveryLocation = "deliveryLocation";
  final String location = "location";
  final String coordinates = "coordinates";
  final String orderType = "orderType";
  final String approximateWeight = "approximateWeight";
  final String dimensions = "dimensions";
  final String productDescription = "productDescription";
  final String type = "type";
  final String date = "date";
  final String time = "time";
  final String length = "length";
  final String width = "width";
  final String height = "height";
  final String status = "status";
  final String lat = "lat";
  final String long = "long";
  final String rating = "rating";
  final String comment = "comment";
  final String userId = "userId";
  final String text = "text";
  final String language = "language";
}

class ApiHeaders {
  static const String contentType = "application/json";
  static const String accept = "application/json";
  static const String authorization = "Authorization";
  static const String authorizationBearer = "Bearer";
}
