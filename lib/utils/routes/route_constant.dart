class RouteConstants {
  static const String initialRoute = 'initialRoute';
  static const String animationOnboarding = 'animationOnboarding';
  static const String customerLogin = 'customerLogin';
  static const String customerSignup = 'customerSignup';

  // Common Authentication Flow
  static const String login = 'login';
  static const String signup = 'signup';
  static const String otpVerification = 'otpVerification';
  static const String createPassword = 'createPassword';
  static const String forgotPass = 'forgotPass';
  static const String accountVerification = 'accountVerification';
  static const String forgetOtpVerification = 'forgetOtpVerification';
  static const String enableLocation = 'enableLocation';

  // Single Driver Section
  static const String singleDriverLogin = 'sdLogin';
  static const String singleDriverSignup = 'sdSignup';
  static const String singleDriverDashboard = 'sdDashboard';

  ////////////////////////cutomer app//////////////////////
  static const String customerhomescreen = 'customer_homescreen';
  static const String customerbottombar = 'customer_bottom_bar';
  static const String customerMarketBottomBar = 'customer_market_bottom_bar';
  static const String customerSellerBottomBar = 'customer_seller_bottom_bar';

  //delivery
  static const String customerDeliveryDashboard = 'customer_delivery_dashboard';
  static const String customerOrderScreen = 'customer_order_screen';
  static const String customerReviewBooking = 'customer_review_booking';
  static const String customerBiddingScreen = 'customer_bidding_screen';
  static const String customerAddMoneyScreen = 'customer_add_money_screen';
  static const String customerHomeReviewBookingScreen =
      'customer_home_review_booking_screen';
  static const String customerTransactionHistoryScreen =
      'customer_transaction_history_screen';
  static const String customerWalletScreen = 'customer_wallet_screen';
  static const String customerTripChatScreen = 'customer_trip_chat_screen';

  //marketplace
  static const String marketDashboard = 'market_dashboard';
  static const String marketproductDetail = 'market_product_detail';
  static const String searchProduct = 'search_product';
  static const String marketCategory = 'market_category_screen';
  static const String marketProductList = 'market_product_list';
  static const String marketSubCategory = 'market_subcategory_screen';
  static const String marketChatDetail = 'market_chat_detail';

  //seller
  static const String sellerScreen = 'seller_dashboard';
  static const String sellerChatDetails = '/seller_chat_details_screen';
  static const String sellerregistration1 = 'seller_registration1_screen';
  static const String sellerregistration2 =
      'seller_registration2_business_screen';
  static const String sellerregistration3 =
      'seller_registration3_verify_screen';
  static const String sellerregistration4 = 'seller_registration4_tax_screen';
  static const String sellerBottomBar = 'seller_bottom_bar';
  static const String addProduct = 'add_product';
}

class AppRoutes {
  // Splash & Auth
  static const String initialRoute = '/';
  static const String animationOnboarding = '/animationOnboarding';
  static const String onboarding = '/onboarding';

  // Common Authentication Flow
  static const String login = '/login';
  static const String signup = '/signup';
  static const String otpVerification = '/otpVerification';
  static const String createPassword = '/createPassword';
  static const String forgotPass = '/forgotPass';
  static const String accountVerification = '/accountVerification';
  static const String forgetOtpVerification = '/forgetOtpVerification';
  static const String enableLocation = '/enableLocation';

  // Customer Auth Section
  static const String customerLogin = '/customerLogin';
  static const String customerSignup = '/customerSignup';

  // Customer Dashboard & Modules
  // static const String customerDashboard = '/customerDashboard';
  // static const String customerHomeScreen = '/customerHomeScreen';
  // static const String homescreen = '/homescreen';
  // static const String bottomBar = '/bottomBar';
  static const String deliveryDashboard = '/deliveryDashboard';
  static const String walletScreen = '/walletScreen';
  static const String addMoney = '/addMoney';
  static const String seeAllTransactions = '/seeAllTransactions';
  static const String moyasarPayment = '/moyasarPayment';
  // static const String reviewBooking = '/reviewBooking';
  // static const String homeReviewBooking = '/homeReviewBooking';

  // Seller

  // static const String sellerBottomBar = '/sellerBottomBar';
  // static const String addProduct = '/addProduct';
  // static const String sellerregistration2 = '/sellerregistration2';
  // static const String sellerregistration3 = '/sellerregistration3';
  // static const String sellerregistration4 = '/sellerregistration4';

  // Profile
  static const String myProfile = '/myProfile';
  static const String profile = '/profile';
  static const String editBusinessInformation = '/editBusinessInformation';
  static const String changeLanguage = '/changeLanguage';
  static const String changePassword = '/changePassword';
  static const String privacyPolicy = '/privacyPolicy';
  static const String refundPolicy = '/refundPolicy';
  static const String helpSupport = '/helpSupport';
  static const String termsAndCondition = '/termsAndCondition';
  static const String notification = '/notification';
  static const String languageScreen = '/changeLanguage';
  static const String emptyNotifications = '/emptyNotifications';
  static const String demoNotification = '/notification';

  // Company Driver
  static const String companyDriverLogin = '/driverLogin';
  static const String driverLogin = '/driverLogin';
  static const String companyDriverDashboard = '/driverDashboard';
  static const String driverBottomBar = '/driverDashboard';
  static const String driverBookingScreen = '/driverBookingScreen';
  static const String viewDriverBooking = '/viewDriverBooking';
  static const String bookingDetails = '/bookingDetails';
  static const String bookingDetailScreen = '/bookingDetailScreen';
  static const String bookingMapDetail = '/bookingMapDetail';
  static const String chatDetailScreen = '/chatDetailScreen';

  // Single Driver
  static const String singleDriverLogin = '/sdLogin';
  static const String sdLogin = '/sdLogin';
  static const String singleDriverSignup = '/sdSignup';
  static const String sdSignup = '/sdSignup';
  static const String singleDriverDashboard = '/sdDashboard';
  static const String sdHomeScreen = '/sdDashboard';
  static const String fullDetailsScreen = '/sdDashboard';
  static const String paymentSuccess = '/paymentSuccess';

  // Compatibility Aliases
  static const String tripChat = '/tripChat';

  //-------------------------Cutomer side------------------------
  static const String customerhomescreen = '/customer_homescreen';
  static const String customerbottombar = '/customer_bottom_bar';
  static const String customerMarketBottomBar = '/customer_market_bottom_bar';
  static const String customerSellerBottomBar = '/customer_seller_bottom_bar';

  //--------------------------delivery side---------------------

  static const String customerDeliveryDashboard =
      '/customer_delivery_dashboard';
  static const String customerOrderScreen = '/customer_order_screen';
  static const String customerReviewBooking = '/customer_review_booking';
  static const String customerBiddingScreen = '/customer_bidding_screen';
  static const String customerAddMoneyScreen = '/customer_add_money_screen';
  static const String customerHomeReviewBookingScreen =
      '/customer_home_review_booking_screen';
  static const String customerTransactionHistoryScreen =
      '/customer_transaction_history_screen';
  static const String customerWalletScreen = '/customer_wallet_screen';
  static const String customerTripChatScreen = '/customer_trip_chat_screen';

  //--------------------------market section---------------------

  static const String marketDashboard = '/market_dashboard';
  static const String marketproductDetail = '/market_product_detail';
  static const String marketCategory = '/market_category_screen';
  static const String marketSubCategory = '/market_subcategory_screen';
  static const String marketChatDetail = '/market_chat_detail';
  static const String marketProductList = '/market_product_list';
  static const String searchProduct = '/search_product';

  //--------------------------seller section---------------------

  static const String sellerScreen = '/seller_dashboard';
  static const String sellerChatDetails = '/seller_chat_details_screen';
  static const String sellerregistration1 = '/seller_registration1_screen';
  static const String sellerregistration2 =
      '/seller_registration2_business_screen';
  static const String sellerregistration3 =
      '/seller_registration3_verify_screen';
  static const String sellerregistration4 = '/seller_registration4_tax_screen';
  static const String addProduct = '/add_product';
}
