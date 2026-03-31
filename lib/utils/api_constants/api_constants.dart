class ApiConstants {
  const ApiConstants._();
  static final baseUrls = _BaseUrls();
  static final endPoints = ApiEndPoints();
}

class _BaseUrls {
  const _BaseUrls();
  // final String url = "https://seer-api-abdallah-noor.onrender.com/api/v1/";
  final String url = "https://seerbackend-syub5.ondigitalocean.app/api/v1/";
}

class ApiEndPoints {
  const ApiEndPoints();
  final String loginEndpoint = "users/auth/login";
  final String registerEndpoint = "users/auth/register";
  final String verifyOtpEndpoint = "users/auth/verify-otp";
  final String resendOtp = "users/auth/send-otp";
  final String forgotPasswordEndpoint = "users/auth/forgot-password";
  final String resetPasswordEndpoint = "users/auth/reset-password";
  final String logoutEndpoint = "users/auth/logout";

  // Profile Section
  final String getCurrentUser = "users/me";
  final String updatePassword = "users/update-password";
  final String notificationSetting = "users/notifications";
  final String helpAndSupport = "users/help-support";
  final String cmsContent = "content";
  final String updateLanguage = "users/language";

  // ************************* Book Your Delivery *************************
  final String vehicleTypes = "customer/vehicle";
  //-----------------delivery list----------------
  final String deliveryList = "customer/delivery";
  final String orderType = "users/order-types";
  final String orderDetail = "customer/delivery";
  final String driverRating = "customer/review";
  final String sendTripChat = "chat/trip";

  // ************************* Market Place *************************
  //home page category / pro list
  final String getCategories = "customer/categories";
  final String getProductsList = "customer/products";
  final String getProductDetail = "customer/products";
  final String getCategoryGroups = "customer/category-groups";
  final String getSubCategories = "customer/subcategories";

  final String getMarketChat = "marketplace/conversations";
  final String buyProduct = "marketplace/buy-now";
  final String getAllMessages = "marketplace/conversation";

  // ************************* Join As A Seller *************************
  final String sellerRegistration = "seller/register";
  final String getProducts = "seller/products";
  final String addProduct = "seller/products";
  final String updateProduct = "seller/products";
  final String sellerProfile = "seller/profile";
  final String updateSellerProfile = "seller/update-profile";
  final String sellerDashboard = "seller/dashboard";
  final String getSellerChat = "marketplace/conversation";

  // ************************* Book Your Delivery *************************
  final String createTrip = "customer/trip";
  final String getTripDetails = "customer/trip/active-bidding";
  final String getBidderDetail = "customer/trip/trip-bidder";
  final String cancelTrip = "customer/trip/cancel";
  final String acceptBid = "customer/trip/accept-bid";
  final String getBanners = "banner";
}
