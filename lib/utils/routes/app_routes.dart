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
import 'package:seer_app/features/common/profile_section/views/screens/common_my_profile_screen.dart';
import 'package:seer_app/features/company_driver/bottom_bar/view/bottom_bar.dart';
import 'package:seer_app/features/company_driver/onboardign/view/onboarding_screen.dart';
import 'package:seer_app/features/customer_app/bottom_bar/view/cutomer_bottom_bar.dart';
import 'package:seer_app/features/customer_app/bottom_bar/view/market_bottom_bar.dart';
import 'package:seer_app/features/customer_app/bottom_bar/view/seller_bottom_bar.dart';
import 'package:seer_app/features/customer_app/homepage/view/screen/homescreen.dart';
import 'package:seer_app/features/single_driver/bottom_bar/view/single_bottom_bar.dart';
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
  static String get searchProduct => AppRoutes.searchProduct;
  static String get marketSubCategory => AppRoutes.marketSubCategory;
  static String get addProduct => AppRoutes.addProduct;
  static String get fullDetailsScreen => AppRoutes.fullDetailsScreen;
  static String get bookingDetails => AppRoutes.bookingDetails;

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
        name: RouteConstants.notificationList,
        path: AppRoutes.notificationList,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, NotificationScreen()),
      ),

      // -------------------- Customer Routes --------------------
      GoRoute(
        name: RouteConstants.customerHomeScreen,
        path: AppRoutes.customerHomeScreen,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, CustomerHomeScreen()),
      ),

      GoRoute(
        name: RouteConstants.customerbottomBar,
        path: AppRoutes.customerbottomBar,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, CustomerBottomBarScreen()),
      ),

      GoRoute(
        name: RouteConstants.marketBottomBar,
        path: AppRoutes.marketBottomBar,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, MarketBottomBar()),
      ),

      GoRoute(
        name: RouteConstants.sellerBottomBar,
        path: AppRoutes.sellerBottomBar,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, SellerBottomBar()),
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

      // -------------------- Driver Routes --------------------
      GoRoute(
        name: RouteConstants.driverbottomBar,
        path: AppRoutes.driverBottomBar,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, SingleBottomBarScreen()),
      ),
    ],
  );
}
