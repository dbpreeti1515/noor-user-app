import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:seer_app/l10n/arb/app_localizations.dart';
import 'package:seer_app/features/common/common_controllers/connectivity_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_json.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class InternetCheckWrapper extends StatefulWidget {
  final Widget child;
  final bool showOverlay;

  const InternetCheckWrapper({
    super.key,
    required this.child,
    this.showOverlay = true,
  });

  @override
  State<InternetCheckWrapper> createState() => _InternetCheckWrapperState();
}

class _InternetCheckWrapperState extends State<InternetCheckWrapper>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleRefresh(ConnectivityController connectivityController) async {
    // Show loading state
    _animationController.reverse();
    await Future.delayed(const Duration(milliseconds: 300));

    // Check connectivity
    await connectivityController.checkInternet();

    // Animate back in if still disconnected
    if (!connectivityController.isConnected.value) {
      _animationController.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Initialize connectivity controller if not already registered
    if (!Get.isRegistered<ConnectivityController>()) {
      Get.put(ConnectivityController(), permanent: true);
    }

    final connectivityController = Get.find<ConnectivityController>();
    final sizer = AppSizer(context);

    return Obx(() {
      // Animate in/out based on connectivity
      if (!connectivityController.isConnected.value && widget.showOverlay) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_animationController.status != AnimationStatus.forward &&
              _animationController.status != AnimationStatus.completed) {
            _animationController.forward();
          }
        });
      } else {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_animationController.status != AnimationStatus.reverse &&
              _animationController.status != AnimationStatus.dismissed) {
            _animationController.reverse();
          }
        });
      }

      return Stack(
        children: [
          widget.child,
          if (widget.showOverlay)
            AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                if (_animationController.isDismissed &&
                    connectivityController.isConnected.value) {
                  return const SizedBox.shrink();
                }
                return FadeTransition(
                  opacity: _fadeAnimation,
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: child,
                  ),
                );
              },
              child: Container(
                color: AppColor.white,
                child: SafeArea(
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.all(sizer.w(24)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Animated WiFi Off Icon
                          TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0.0, end: 1.0),
                            duration: const Duration(milliseconds: 800),
                            curve: Curves.elasticOut,
                            builder: (context, value, child) {
                              return Transform.scale(
                                scale: value,
                                child: Container(
                                  width: sizer.w(120),
                                  height: sizer.w(120),
                                  decoration: BoxDecoration(
                                    color: AppColor.greenText.withValues(
                                      alpha: 0.1,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Lottie.asset(
                                    AppJson.noInternet,
                                    alignment: Alignment.center,
                                  ),
                                ),
                              );
                            },
                          ),
                          SizedBox(height: sizer.h(32)),
                          // Title
                          MyMontserratText(
                            text:
                                AppLocalizations.of(
                                  context,
                                )!.noInternetConnection,
                            fontSize: sizer.w(24),
                            fontWeight: FontWeight.bold,
                            color: AppColor.black,
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: sizer.h(16)),
                          // Description
                          MyMontserratText(
                            text:
                                AppLocalizations.of(
                                  context,
                                )!.pleaseCheckYourInternetConnectionAndTryAgain,
                            fontSize: sizer.w(16),
                            color: AppColor.textGrey,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                          ),
                          SizedBox(height: sizer.h(40)),

                          ReusableButton(
                            width: sizer.w(200),
                            onTap: () => _handleRefresh(connectivityController),
                            iconData: Icons.refresh,
                            iconColor: AppColor.white,
                            text: AppLocalizations.of(context)!.retry,

                            backgroundColor: AppColor.greenText,
                            textColor: AppColor.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      );
    });
  }
}
