import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/authentication/views/screens/login_screen.dart';
import 'package:seer_app/features/authentication/views/screens/signup_screen.dart';
import 'package:seer_app/features/bottom_bar/view/bottom_bar.dart';
import 'package:seer_app/features/onboardign/view/onboarding_screen.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/views/screens/delivery_dashboard.dart';
import 'package:seer_app/features/homepage/view/screen/homescreen.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/views/screens/review_booking.dart';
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
    ],
  );
}
