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
import 'package:seer_app/features/common/splash/splashScreen/views/splash_screen_view.dart';
import 'package:seer_app/features/customer_app/bottom_bar/view/bottom_bar.dart'
    as customer;
import 'package:seer_app/features/customer_app/bottom_bar/view/market_bottom_bar.dart'
    as customer;
import 'package:seer_app/features/customer_app/bottom_bar/view/seller_bottom_bar.dart'
    as customer;
import 'package:seer_app/features/customer_app/profile/views/screens/my_profile_screen.dart';
import 'package:seer_app/features/company_driver/authentication/views/screens/login_screen.dart'
    as company_driver;
import 'package:seer_app/features/company_driver/bottom_bar/view/bottom_bar.dart'
    as company_driver;
import 'package:seer_app/features/single_driver/bottom_bar/view/bottom_bar.dart'
    as single_driver;
import 'package:seer_app/features/single_driver/booking_section/views/screens/booking_screen.dart'
    as single_driver;
import 'package:seer_app/features/single_driver/home_section/views/screens/home_screen.dart'
    as single_driver;
import 'package:seer_app/features/common/onboarding/view/animation_onboarding.dart';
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
  static String get driverBottomBar => AppRoutes.driverBottomBar;
  static String get CustomerHomeScreen => AppRoutes.customerHomeScreen;
  static String get profile => AppRoutes.profile;
  static String get searchProduct => AppRoutes.searchProduct;
  static String get marketSubCategory => AppRoutes.marketSubCategory;
  static String get marketBottomBar => AppRoutes.marketBottomBar;
  static String get addProduct => AppRoutes.addProduct;
  static String get accountVerification => AppRoutes.accountVerification;
  static String get otpVerification => AppRoutes.otpVerification;
  static String get bottomBar => AppRoutes.bottomBar;
  static String get homescreen => AppRoutes.homescreen;
  static String get fullDetailsScreen => AppRoutes.fullDetailsScreen;
  static String get bookingDetails => AppRoutes.bookingDetails;
  static String get enableLocation => AppRoutes.enableLocation;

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

      ////////////////////////////////////////////////

      // --- Customer Auth ---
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

      ////////////////////////////////////////////////////////////
      ///
      ///
      ///

      // --- Customer Dashboard ---
      GoRoute(
        path: AppRoutes.customerDashboard,
        builder: (context, state) => customer.BottomBarScreen(),
      ),
      GoRoute(
        path: AppRoutes.marketBottomBar,
        builder: (context, state) => customer.MarketBottomBar(),
      ),
      GoRoute(
        path: AppRoutes.sellerBottomBar,
        builder: (context, state) => customer.SellerBottomBar(),
      ),
      GoRoute(
        path: AppRoutes.myProfile,
        builder: (context, state) => MyCustomerProfileScreen(),
      ),

      // --- Company Driver ---
      GoRoute(
        path: AppRoutes.companyDriverLogin,
        builder: (context, state) => company_driver.DriverLoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.companyDriverDashboard,
        builder: (context, state) => company_driver.DriverBottomBarScreen(),
      ),

      // --- Single Driver ---
      GoRoute(
        path: AppRoutes.singleDriverDashboard,
        builder: (context, state) => single_driver.BottomBarScreen(),
      ),
      GoRoute(
        path: AppRoutes.sdHomeScreen,
        builder: (context, state) => single_driver.SingleDriverHomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.driverBookingScreen,
        builder: (context, state) => single_driver.SingleDriverBookingScreen(),
      ),
    ],
  );
}
