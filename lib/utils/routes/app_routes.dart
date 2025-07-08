import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/authentication/views/screens/create_password_screen.dart';
import 'package:seer_app/features/authentication/views/screens/forget_otp_verification_screen.dart';
import 'package:seer_app/features/authentication/views/screens/forgot_pass_screen.dart';
import 'package:seer_app/features/authentication/views/screens/login_screen.dart';
import 'package:seer_app/features/authentication/views/screens/otp_verification_screen.dart';
import 'package:seer_app/features/authentication/views/screens/signup_screen.dart';
import 'package:seer_app/features/onboardign/view/onboarding_screen.dart';
import 'package:seer_app/features/section_13/view/homescreen.dart';
import 'package:seer_app/features/splash/splashScreen/views/splash_screen_view.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class AppRouter {
  static Page _buildTransitionPage(
    BuildContext context,
    GoRouterState state,
    Widget child,
  ) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }

  static GoRouter router = GoRouter(
    routes: [
      GoRoute(
        name: RouteConstants.initialRoute,
        path: AppRoutes.initialRoute,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, SplashScreen()),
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

        name: RouteConstants.login,
        path: AppRoutes.login,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, LoginScreen()),
      ),
      GoRoute(
        name: RouteConstants.signup,
        path: AppRoutes.signup,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, SignupScreen()),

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
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, OtpVerificationScreen()),
      ),
      GoRoute(
        name: RouteConstants.createPassword,
        path: AppRoutes.createPassword,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, CreatePasswordScreen()),
      ),
      GoRoute(
        name: RouteConstants.forgetOtpVerification,
        path: AppRoutes.forgetOtpVerification,
        pageBuilder:
            (context, state) => _buildTransitionPage(
              context,
              state,
              ForgetOtpVerificationScreen(),
            ),
      ),
    ],
  );
}
