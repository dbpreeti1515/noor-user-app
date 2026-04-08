import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/common/authentication/view/common_account_verification.dart';
import 'package:seer_app/features/common/authentication/view/common_create_password_screen.dart';
import 'package:seer_app/features/common/authentication/view/common_enable_location_screen.dart';
import 'package:seer_app/features/common/authentication/view/common_forgot_otp_verify.dart';
import 'package:seer_app/features/common/authentication/view/common_forgot_password.dart';
import 'package:seer_app/features/common/authentication/view/common_login_screen.dart';
import 'package:seer_app/features/common/authentication/view/common_otp_verification.dart';
import 'package:seer_app/features/common/authentication/view/common_sign_up_screen.dart';
import 'package:seer_app/features/common/notification/views/notifications.dart';
import 'package:seer_app/features/common/profile_section/views/screens/common_change_language_screen.dart';
import 'package:seer_app/features/common/profile_section/views/screens/common_change_password_screen.dart';
import 'package:seer_app/features/common/profile_section/views/screens/common_edit_business_information.dart';
import 'package:seer_app/features/common/profile_section/views/screens/common_help_support_screen.dart';
import 'package:seer_app/features/common/profile_section/views/screens/common_notification_screen.dart';
import 'package:seer_app/features/common/profile_section/views/screens/common_privacy_policy_screen.dart';
import 'package:seer_app/features/common/profile_section/views/screens/common_profile_screen.dart';
import 'package:seer_app/features/common/profile_section/views/screens/common_refund_policy_screen.dart';
import 'package:seer_app/features/common/profile_section/views/screens/common_terms_and_condition_screen.dart';
import 'package:seer_app/features/common/splash/splashScreen/views/splash_screen_view.dart';
import 'package:seer_app/features/company_driver/bottom_bar/view/bottom_bar.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/bidding_section/views/screens/customer_bidding_screen.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/views/screens/customer_add_money_screen.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/views/screens/customer_delivery_dashboard.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/views/screens/customer_home_review_booking_screen.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/views/screens/customer_transaction_history_screen.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/views/screens/customer_wallet_screen.dart';
import 'package:seer_app/features/customer_app/payment/views/screens/moyasar_payment_screen.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_section/views/screens/customer_review_booking.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_section/views/screens/customer_order_screen.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_section/views/screens/customer_trip_chat_screen.dart';
import 'package:seer_app/features/customer_app/bottom_bar/view/Customer_seller_bottom_bar.dart';
import 'package:seer_app/features/customer_app/bottom_bar/view/customer_market_bottom_bar.dart';
import 'package:seer_app/features/customer_app/explore_market_place/home_dashboard_section/views/screens/market_dashboard.dart';
import 'package:seer_app/features/customer_app/explore_market_place/home_dashboard_section/views/screens/market_product_detail.dart';
import 'package:seer_app/features/customer_app/explore_market_place/home_dashboard_section/views/screens/search_product.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_categories_section/views/screens/market_category_screen.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_categories_section/views/screens/market_product_list.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_categories_section/views/screens/subcategory_screen.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_chatting_section/views/screens/market_detail_chat.dart';
import 'package:seer_app/features/customer_app/homepage/view/screen/customer_homescreen.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/home_dashboard_section/views/screens/seller_dashboard.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_chat_section/views/seller_chat_details_screen.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_product_section/models/seller_product_model.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_product_section/views/screens/add_product_screen.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_registration_section/views/screens/seller_registration2_business_screen.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_registration_section/views/screens/seller_registration3_verify_screen.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_registration_section/views/screens/seller_registrtion4_tax_screen.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_registration_section/views/screens/seller_screen.dart';
import 'package:seer_app/features/common/profile_section/views/screens/common_my_profile_screen.dart';
import 'package:seer_app/features/company_driver/onboardign/view/onboarding_screen.dart';
import 'package:seer_app/features/customer_app/bottom_bar/view/cutomer_bottom_bar.dart';
import 'package:seer_app/features/common_driver_sections/common_screens/common_booking_detail_screen.dart';
import 'package:seer_app/features/common/onboarding/view/animation_onboarding.dart';
import 'package:seer_app/features/common_driver_sections/common_screens/common_booking_map_screen.dart';
import 'package:seer_app/features/common_driver_sections/common_screens/common_chat_details_screen.dart'
    show CommonChatDetailScreen;
import 'package:seer_app/features/single_driver/bottom_bar/view/single_bottom_bar.dart';
import 'package:seer_app/features/single_driver/home_section/views/screens/full_details_screen.dart';
import 'package:seer_app/utils/components/back_button_handler/back_button_handler.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class AppRouter {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();
  static Widget _wrapWithBackButtonHandler(Widget child) {
    return BackButtonHandler(child: child);
  }

  static Page _buildTransitionPage(
    BuildContext context,
    GoRouterState state,
    Widget child,
  ) {
    return CustomTransitionPage(
      key: state.pageKey,
      transitionDuration: const Duration(milliseconds: 350),
      child: _wrapWithBackButtonHandler(child),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curvedAnimation = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );

        return FadeTransition(
          opacity: curvedAnimation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.08, 0.0), // slide from right
              end: Offset.zero,
            ).animate(curvedAnimation),
            child: ScaleTransition(
              scale: Tween<double>(
                begin: 0.96,
                end: 1.0,
              ).animate(curvedAnimation),
              child: child,
            ),
          ),
        );
      },
    );
  }

  // Compatibility Accessors
  static String get searchProduct => AppRoutes.searchProduct;
  static String get marketSubCategory => AppRoutes.marketSubCategory;
  static String get addProduct => AppRoutes.addProduct;

  static final GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    routes: [
      GoRoute(
        name: RouteConstants.initialRoute,
        path: AppRoutes.initialRoute,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, SplashScreen()),
      ),

      GoRoute(
        name: RouteConstants.animationOnboarding,
        path: AppRoutes.animationOnboarding,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, AnimationOnboarding()),
      ),

      GoRoute(
        name: RouteConstants.customerOnboarding,
        path: AppRoutes.customerOnboarding,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, CompanyOnboardingScreen()),
      ),

      GoRoute(
        name: RouteConstants.driversOnboarding,
        path: AppRoutes.driversOnboarding,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, CompanyOnboardingScreen()),
      ),
      // --- Common Auth  ---
      GoRoute(
        name: RouteConstants.login,
        path: AppRoutes.login,
        pageBuilder: (context, state) {
          final data = state.extra as Map<String, dynamic>;
          final role = data['role'] as String? ?? 'customer';
          return _buildTransitionPage(
            context,
            state,
            CommonLoginScreen(role: role),
          );
        },
      ),

      GoRoute(
        name: RouteConstants.signup,
        path: AppRoutes.signup,
        pageBuilder: (context, state) {
          final data = state.extra as Map<String, dynamic>;
          final role = data['role'] as String? ?? 'customer';
          return _buildTransitionPage(
            context,
            state,
            CommonSignUpScreen(role: role),
          );
        },
      ),

      GoRoute(
        name: RouteConstants.otpVerification,
        path: AppRoutes.otpVerification,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              CommonOtpVerificationScreen(),
            ),
      ),
      GoRoute(
        name: RouteConstants.createPassword,
        path: AppRoutes.createPassword,
        pageBuilder: (context, state) {
          final data = state.extra as Map<String, dynamic>;
          final phoneNumber = data['number'] as String? ?? 'phone number';
          return _buildTransitionPage(
            context,
            state,
            CommonCreatePasswordScreen(phoneNumber: phoneNumber),
          );
        },
      ),

      GoRoute(
        name: RouteConstants.forgotPass,
        path: AppRoutes.forgotPass,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, CommonForgotPassScreen()),
      ),

      GoRoute(
        name: RouteConstants.forgetOtpVerification,
        path: AppRoutes.forgetOtpVerification,
        pageBuilder: (context, state) {
          final data = state.extra as Map<String, dynamic>;
          final phoneNumber = data['number'] as String? ?? 'phone number';
          return _buildTransitionPage(
            context,
            state,
            CommonForgetOtpVerificationScreen(phoneNumber: phoneNumber),
          );
        },
      ),
      GoRoute(
        name: RouteConstants.accountVerification,
        path: AppRoutes.accountVerification,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              CommonAccountVerificationScreen(),
            ),
      ),
      GoRoute(
        name: RouteConstants.enableLocation,
        path: AppRoutes.enableLocation,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              CommonEnableLocationScreen(),
            ),
      ),

      ///////////////////////////////////////////////////////////////////////////////////
      ///
      ///
      ////////////////////////////////Customer///////////////////////////////////////////
      GoRoute(
        name: RouteConstants.customerhomescreen,
        path: AppRoutes.customerhomescreen,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, CustomerHomeScreen()),
      ),
      GoRoute(
        name: RouteConstants.customerbottombar,
        path: AppRoutes.customerbottombar,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, CustomerBottomBarScreen()),
      ),
      GoRoute(
        name: RouteConstants.customerSellerBottomBar,
        path: AppRoutes.customerSellerBottomBar,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, CustomerSellerBottomBar()),
      ),
      GoRoute(
        name: RouteConstants.customerMarketBottomBar,
        path: AppRoutes.customerMarketBottomBar,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, CustomerMarketBottomBar()),
      ),

      ///
      ////////////////////////////////delivery///////////////////////////////////////////
      GoRoute(
        name: RouteConstants.customerDeliveryDashboard,
        path: AppRoutes.customerDeliveryDashboard,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              CustomerDeliveryDashboard(),
            ),
      ),
      GoRoute(
        name: RouteConstants.customerOrderScreen,
        path: AppRoutes.customerOrderScreen,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, CustomerOrderScreen()),
      ),
      GoRoute(
        name: RouteConstants.customerReviewBooking,
        path: AppRoutes.customerReviewBooking,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              CustomerReviewBookingScreen(),
            ),
      ),
      GoRoute(
        name: RouteConstants.customerTripChatScreen,
        path: AppRoutes.customerTripChatScreen,
        pageBuilder: (context, state) {
          final extra = state.extra;

          String id = '';
          String name = '';
          String imageUrl = '';
          bool completed = false;

          if (extra is Map<String, dynamic>) {
            id = extra['id'] as String? ?? '';
            name = extra['name'] as String? ?? '';
            imageUrl = extra['imageUrl'] as String? ?? '';
            completed = extra['completed'] as bool? ?? false;
          }

          return _buildTransitionPage(
            context,
            state,
            CustomerTripChatScreen(
              tripId: id,
              name: name,
              imageUrl: imageUrl,
              completed: completed,
            ),
          );
        },
      ),
      GoRoute(
        name: RouteConstants.customerBiddingScreen,
        path: AppRoutes.customerBiddingScreen,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, CustomerBiddingScreen()),
      ),

      GoRoute(
        name: RouteConstants.customerAddMoneyScreen,
        path: AppRoutes.customerAddMoneyScreen,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, CustomerAddMoneyScreen()),
      ),

      GoRoute(
        name: RouteConstants.customerHomeReviewBookingScreen,
        path: AppRoutes.customerHomeReviewBookingScreen,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              CustomerHomeReviewBookingScreen(),
            ),
      ),
      GoRoute(
        name: RouteConstants.customerTransactionHistoryScreen,
        path: AppRoutes.customerTransactionHistoryScreen,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              CustomerTransactionHistoryScreen(),
            ),
      ),
      GoRoute(
        name: RouteConstants.customerWalletScreen,
        path: AppRoutes.customerWalletScreen,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, CustomerWalletScreen()),
      ),
      GoRoute(
        name: RouteConstants.moyasarPayment,
        path: AppRoutes.moyasarPayment,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          final amount = extra?['amount'] as int? ?? 0;
          final description = extra?['description'] as String? ?? 'Payment';
          return _buildTransitionPage(
            context,
            state,
            MoyasarPaymentScreen(
              paymentAmount: amount,
              paymentDescription: description,
            ),
          );
        },
      ),

      ///
      ////////////////////////////////market section///////////////////////////////////
      ///
      GoRoute(
        name: RouteConstants.marketChatDetail,
        path: AppRoutes.marketChatDetail,
        pageBuilder: (context, state) {
          final extra = state.extra;

          String id = '';
          String name = '';
          String imageUrl = '';

          if (extra is Map<String, dynamic>) {
            id = extra['id'] as String? ?? '';
            name = extra['name'] as String? ?? '';
            imageUrl = extra['imageUrl'] as String? ?? '';
          }

          return _buildTransitionPage(
            context,
            state,
            MarketDetailChatScreen(
              conversationId: id,
              name: name,
              imageUrl: imageUrl,
            ),
          );
        },
      ),

      GoRoute(
        name: RouteConstants.marketDashboard,
        path: AppRoutes.marketDashboard,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, MarketDashboard()),
      ),
      GoRoute(
        name: RouteConstants.marketproductDetail,
        path: AppRoutes.marketproductDetail,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, MarketProductDetail()),
      ),
      GoRoute(
        name: RouteConstants.searchProduct,
        path: AppRoutes.searchProduct,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, SearchProduct()),
      ),

      GoRoute(
        name: RouteConstants.marketCategory,
        path: AppRoutes.marketCategory,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, MarketCategoryScreen()),
      ),
      GoRoute(
        name: RouteConstants.marketSubCategory,
        path: AppRoutes.marketSubCategory,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          final id = extra['categoryId'] as String;
          final name = extra['name'] as String;
          final image = extra['image'] as String;
          return _buildTransitionPage(
            context,
            state,
            SubcategoryScreen(
              categoryId: id,
              categoryName: name,
              categoryImage: image,
            ),
          );
        },
      ),

      GoRoute(
        name: RouteConstants.marketProductList,
        path: AppRoutes.marketProductList,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          final id = extra?['subCategoryId'] as String?;
          final categoryId = extra?['categoryId'] as String?;
          final name = extra?['name'] as String?;
          return _buildTransitionPage(
            context,
            state,
            MarketProductList(
              subCategoryId: id,
              subCategoryName: name,
              categoryId: categoryId,
            ),
          );
        },
      ),

      ///
      ////////////////////////////////seller section///////////////////////////////////
      ///
      GoRoute(
        name: RouteConstants.sellerScreen,
        path: AppRoutes.sellerScreen,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, SellerDashboard()),
      ),

      GoRoute(
        name: RouteConstants.sellerChatDetails,
        path: AppRoutes.sellerChatDetails,
        pageBuilder: (context, state) {
          final extra = state.extra;

          String id = '';
          String name = '';
          String imageUrl = '';

          if (extra is Map<String, dynamic>) {
            id = extra['id'] as String? ?? '';
            name = extra['name'] as String? ?? '';
            imageUrl = extra['imageUrl'] as String? ?? '';
          }
          return _buildTransitionPage(
            context,
            state,
            SellerChatDetailScreen(
              conversationId: id,
              name: name,
              imageUrl: imageUrl,
            ),
          );
        },
      ),
      GoRoute(
        name: RouteConstants.addProduct,
        path: AppRoutes.addProduct,
        pageBuilder: (context, state) {
          final product = state.extra as SellerProductModel?;
          return _buildTransitionPage(
            context,
            state,
            AddProductScreen(product: product),
          );
        },
      ),
      // ------------ Common Profile Routes----------------
      GoRoute(
        name: RouteConstants.editProfile,
        path: AppRoutes.editProfile,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, CommonEditProfileScreen()),
      ),

      GoRoute(
        name: RouteConstants.profile,
        path: AppRoutes.profile,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, CommonProfileScreen()),
      ),

      GoRoute(
        name: RouteConstants.editBusinessInformation,
        path: AppRoutes.editBusinessInformation,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              CommonEditBusinessInformationScreen(),
            ),
      ),

      GoRoute(
        name: RouteConstants.changeLanguage,
        path: AppRoutes.changeLanguage,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              CommonChangeLanguageScreen(),
            ),
      ),

      GoRoute(
        name: RouteConstants.changePassword,
        path: AppRoutes.changePassword,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              CommonChangePasswordScreen(),
            ),
      ),

      GoRoute(
        name: RouteConstants.privacyPolicy,
        path: AppRoutes.privacyPolicy,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              CommonPrivacyPolicyScreen(),
            ),
      ),

      GoRoute(
        name: RouteConstants.refundPolicy,
        path: AppRoutes.refundPolicy,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              CommonRefundPolicyScreen(),
            ),
      ),

      GoRoute(
        name: RouteConstants.helpSupport,
        path: AppRoutes.helpSupport,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, CommonHelpSupportScreen()),
      ),

      GoRoute(
        name: RouteConstants.termsAndCondition,
        path: AppRoutes.termsAndCondition,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              CommonTermsAndConditionScreen(),
            ),
      ),

      GoRoute(
        name: RouteConstants.sellerregistration1,
        path: AppRoutes.sellerregistration1,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, SellerScreen()),
      ),

      GoRoute(
        name: RouteConstants.sellerregistration2,
        path: AppRoutes.sellerregistration2,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              SellerRegistration2BusinessScreen(),
            ),
      ),

      GoRoute(
        name: RouteConstants.notification,
        path: AppRoutes.notification,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              CommonNotificationScreen(),
            ),
      ),

      GoRoute(
        name: RouteConstants.sellerregistration3,
        path: AppRoutes.sellerregistration3,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              SellerRegistration3VerifyScreen(),
            ),
      ),
      GoRoute(
        name: RouteConstants.sellerregistration4,
        path: AppRoutes.sellerregistration4,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              SellerRegistration4TaxScreen(),
            ),
      ),

      ////////////////////////////////////////////////////////////////
      ///
      ///
      ///////////////////////////Customer//////////////////////////////
      // --- Customer Dashboard ---
      GoRoute(
        name: RouteConstants.notificationList,
        path: AppRoutes.notificationList,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, NotificationScreen()),
      ),

      // -------------------- Driver Routes --------------------
      GoRoute(
        name: RouteConstants.driverbottomBar,
        path: AppRoutes.driverbottomBar,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, SingleBottomBarScreen()),
      ),
      GoRoute(
        name: RouteConstants.bookingDetailScreen,
        path: AppRoutes.bookingDetailScreen,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              CommonBookingDetailScreen(),
            ),
      ),
      GoRoute(
        name: RouteConstants.bookingMapDetail,
        path: AppRoutes.bookingMapDetail,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, CommonBookingMapScreen()),
      ),

      GoRoute(
        name: RouteConstants.chatDetailScreen,
        path: AppRoutes.chatDetailScreen,
        pageBuilder: (context, state) {
          final extra = state.extra;

          String id = '';
          String name = '';
          String imageUrl = '';

          if (extra is Map<String, dynamic>) {
            id = extra['id'] as String? ?? '';
            name = extra['name'] as String? ?? '';
            imageUrl = extra['imageUrl'] as String? ?? '';
          }

          return _buildTransitionPage(
            context,
            state,
            CommonChatDetailScreen(tripId: id, name: name, imageUrl: imageUrl),
          );
        },
      ),
      GoRoute(
        name: RouteConstants.fullDetailScreen,
        path: AppRoutes.fullDetailScreen,
        pageBuilder: (context, state) {
          final id = state.extra as String;
          return _buildTransitionPage(
            context,
            state,
            FullDetailsScreen(id: id),
          );
        },
      ),

      // -------------------- Company Routes --------------------
      GoRoute(
        name: RouteConstants.companybottomBar,
        path: AppRoutes.companybottomBar,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              CompanyDriverBottomBarScreen(),
            ),
      ),
    ],
  );
}
