import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/authentication/views/screens/account_verification_screen.dart';
import 'package:seer_app/features/authentication/views/screens/create_password_screen.dart';
import 'package:seer_app/features/authentication/views/screens/forget_otp_verification_screen.dart';
import 'package:seer_app/features/authentication/views/screens/forgot_pass_screen.dart';
import 'package:seer_app/features/authentication/views/screens/login_screen.dart';
import 'package:seer_app/features/authentication/views/screens/otp_verification_screen.dart';
import 'package:seer_app/features/authentication/views/screens/signup_screen.dart';
import 'package:seer_app/features/join_as_a_seller/seller_chat_section/views/seller_chat_details_screen.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/views/screens/trip_chat_screen.dart';
import 'package:seer_app/features/explore_market_place/market_chatting_section/views/screens/market_detail_chat.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/views/screens/review_booking_screen.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/views/screens/add_money_screen.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/views/screens/transaction_history_screen.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/views/screens/wallet_screen.dart';
import 'package:seer_app/features/bottom_bar/view/bottom_bar.dart';
import 'package:seer_app/features/bottom_bar/view/market_bottom_bar.dart';
import 'package:seer_app/features/bottom_bar/view/seller_bottom_bar.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/views/screens/market_dashboard.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/views/screens/market_product_detail.dart';
import 'package:seer_app/features/explore_market_place/market_categories_section/views/screens/market_product_list.dart';
import 'package:seer_app/features/explore_market_place/market_categories_section/views/screens/market_category_screen.dart';
import 'package:seer_app/features/explore_market_place/market_categories_section/views/screens/subcategory_screen.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/views/screens/search_product.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/models/seller_product_model.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/views/screens/add_product_screen.dart';
import 'package:seer_app/features/notification/views/notifications.dart';
import 'package:seer_app/features/onboarding/view/animation_onboarding.dart';
import 'package:seer_app/features/onboarding/view/onboarding_screen.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/views/screens/delivery_dashboard.dart';
import 'package:seer_app/features/homepage/view/screen/homescreen.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/views/screens/review_booking.dart';
import 'package:seer_app/features/profile/views/screens/change_language_screen.dart';
import 'package:seer_app/features/profile/views/screens/change_password_screen.dart';
import 'package:seer_app/features/profile/views/screens/edit_business_information.dart';
import 'package:seer_app/features/profile/views/screens/help_support_screen.dart';
import 'package:seer_app/features/profile/views/screens/my_profile_screen.dart';
import 'package:seer_app/features/profile/views/screens/notification_screen.dart';
import 'package:seer_app/features/profile/views/screens/privacy_policy_screen.dart';
import 'package:seer_app/features/profile/views/screens/refund_policy_screen.dart';
import 'package:seer_app/features/payment/views/screens/moyasar_payment_screen.dart';
import 'package:seer_app/features/profile/views/screens/profile_screen.dart';
import 'package:seer_app/features/profile/views/screens/terms_and_condition_screen.dart';
import 'package:seer_app/features/join_as_a_seller/seller_registration_section/views/screens/seller_registration2_business_screen.dart';
import 'package:seer_app/features/join_as_a_seller/seller_registration_section/views/screens/seller_registration3_verify_screen.dart';
import 'package:seer_app/features/join_as_a_seller/seller_registration_section/views/screens/seller_registrtion4_tax_screen.dart';
import 'package:seer_app/features/join_as_a_seller/seller_registration_section/views/screens/seller_screen.dart';
import 'package:seer_app/features/splash/splashScreen/views/splash_screen_view.dart';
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

  static GoRouter router = GoRouter(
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
        name: RouteConstants.login,
        path: AppRoutes.login,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, LoginScreen()),
      ),
      GoRoute(
        name: RouteConstants.bottomBar,
        path: AppRoutes.bottomBar,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, BottomBarScreen()),
      ),
      GoRoute(
        name: RouteConstants.onboarding,
        path: AppRoutes.onboarding,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, OnboardingScreen()),
      ),
      GoRoute(
        name: RouteConstants.homescreen,
        path: AppRoutes.homescreen,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, Homescreen()),
      ),
      GoRoute(
        name: RouteConstants.accountVerification,
        path: AppRoutes.accountVerification,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              AccountVerificationScreen(),
            ),
      ),
      GoRoute(
        name: RouteConstants.signup,
        path: AppRoutes.signup,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, SignupScreen()),
      ),
      GoRoute(
        name: RouteConstants.deliveryDashboard,
        path: AppRoutes.deliveryDashboard,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, DeliveryDashboard()),
      ),
      GoRoute(
        name: RouteConstants.reviewBooking,
        path: AppRoutes.reviewBooking,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, ReviewBookingScreen()),
      ),
      GoRoute(
        name: RouteConstants.homeReviewBooking,
        path: AppRoutes.homeReviewBooking,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, HomeReviewBookingScreen()),
      ),
      GoRoute(
        name: RouteConstants.forgotPass,
        path: AppRoutes.forgotPass,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, ForgotPassScreen()),
      ),
      GoRoute(
        name: RouteConstants.otpVerification,
        path: AppRoutes.otpVerification,
        pageBuilder: (context, state) {
          final data = state.extra as Map<String, dynamic>;
          final phoneNumber = data['number'] as String? ?? 'phone number';
          return _buildTransitionPage(
            context,
            state,
            OtpVerificationScreen(phoneNumber: phoneNumber),
          );
        },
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
            CreatePasswordScreen(phoneNumber: phoneNumber),
          );
        },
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
            ForgetOtpVerificationScreen(phoneNumber: phoneNumber),
          );
        },
      ),
      GoRoute(
        name: RouteConstants.profile,
        path: AppRoutes.profile,
        pageBuilder: (context, state) {
          final origin = state.extra as String? ?? "";
          return _buildTransitionPage(
            context,
            state,
            ProfileScreen(origin: origin),
          );
        },
      ),
      GoRoute(
        name: RouteConstants.myProfile,
        path: AppRoutes.myProfile,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, MyProfileScreen()),
      ),
      GoRoute(
        name: RouteConstants.changePassword,
        path: AppRoutes.changePassword,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, ChangePasswordScreen()),
      ),
      GoRoute(
        name: RouteConstants.privacyPolicy,
        path: AppRoutes.privacyPolicy,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, PrivacyPolicyScreen()),
      ),
      GoRoute(
        name: RouteConstants.refundPolicy,
        path: AppRoutes.refundPolicy,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, RefundPolicyScreen()),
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
      GoRoute(
        name: RouteConstants.termsAndCondition,
        path: AppRoutes.termsAndCondition,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, TermsAndConditionScreen()),
      ),
      GoRoute(
        name: RouteConstants.notification,
        path: AppRoutes.notification,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, NotificationScreen()),
      ),
      GoRoute(
        name: RouteConstants.helpSupport,
        path: AppRoutes.helpSupport,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, HelpSupportScreen()),
      ),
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
        name: RouteConstants.tripChat,
        path: AppRoutes.tripChat,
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
            TripChatScreen(
              tripId: id,
              name: name,
              imageUrl: imageUrl,
              completed: completed,
            ),
          );
        },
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
        name: RouteConstants.marketBottomBar,
        path: AppRoutes.marketBottomBar,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, MarketBottomBar()),
      ),
      // Market Place screens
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
        name: RouteConstants.searchProduct,
        path: AppRoutes.searchProduct,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, SearchProduct()),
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

      //-------------------------seller side------------------------
      GoRoute(
        name: RouteConstants.sellerBottomBar,
        path: AppRoutes.sellerBottomBar,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, SellerBottomBar()),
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
      GoRoute(
        name: RouteConstants.sellerScreen,
        path: AppRoutes.sellerScreen,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, SellerScreen()),
      ),
      // GoRoute(
      //   name: RouteConstants.sellerregistration1,
      //   path: AppRoutes.sellerregistration1,
      //   pageBuilder:
      //       (context, state) => _buildTransitionPage(
      //         context,
      //         state,
      //         SellerRegistration1Screen(),
      //       ),
      // ),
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
      GoRoute(
        name: RouteConstants.emptyNotifications,
        path: AppRoutes.emptyNotifications,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, Notifications()),
      ),

      GoRoute(
        name: RouteConstants.changeLanguage,
        path: AppRoutes.changeLanguage,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, ChangeLanguageScreen()),
      ),
      GoRoute(
        name: RouteConstants.walletScreen,
        path: AppRoutes.walletScreen,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, WalletScreen()),
      ),
      GoRoute(
        name: RouteConstants.addMoney,
        path: AppRoutes.addMoney,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          final origin = extra?['origin'] as String?;
          return _buildTransitionPage(
            context,
            state,
            AddMoneyScreen(origin: origin ?? ''),
          );
        },
      ),
      GoRoute(
        name: RouteConstants.seeAllTransactions,
        path: AppRoutes.seeAllTransactions,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              TransactionHistoryScreen(),
            ),
      ),
      GoRoute(
        name: RouteConstants.editBusinessInformation,
        path: AppRoutes.editBusinessInformation,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              EditBusinessInformationScreen(),
            ),
      ),
    ],
  );
}
