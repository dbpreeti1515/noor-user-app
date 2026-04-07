import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class PendingTripDialog extends StatelessWidget {
  const PendingTripDialog({super.key});

  static void show(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => const PendingTripDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Dialog(
      insetPadding: EdgeInsets.symmetric(horizontal: sizer.w(50)),
      backgroundColor: Colors.transparent,
      elevation: 0,
      child:
          Container(
            padding: EdgeInsets.all(sizer.w(24)),
            decoration: BoxDecoration(
              color: AppColor.white,
              borderRadius: BorderRadius.circular(sizer.w(20)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Animated Icon
                Container(
                      padding: EdgeInsets.all(sizer.w(18)),
                      decoration: BoxDecoration(
                        color: AppColor.primaryColor2.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.warning_amber_rounded,
                        size: sizer.w(44),
                        color: AppColor.primaryColor2,
                      ),
                    )
                    .animate()
                    .scale(duration: 110.ms, curve: Curves.easeInOut)
                    .shake(delay: 100.ms, hz: 4),

                SizedBox(height: sizer.h(20)),

                // Title
                MyMontserratText(
                  text: L10n.tr.activeTripFound,
                  fontWeight: FontWeight.w700,
                  color: AppColor.primaryColor2,
                  fontSize: sizer.w(22),
                  textAlign: TextAlign.center,
                ).animate().fade(delay: 100.ms).slideY(begin: 0.2, end: 0),

                SizedBox(height: sizer.h(12)),

                // Description
                MyMontserratText(
                  text: L10n.tr.activeTripDescription,
                  fontWeight: FontWeight.w400,
                  color: AppColor.textGreyColor,
                  fontSize: sizer.w(15),
                  textAlign: TextAlign.center,
                  maxLines: 4,
                ).animate().fade(delay: 200.ms).slideY(begin: 0.2, end: 0),

                SizedBox(height: sizer.h(32)),

                // Button
                SizedBox(
                      width: double.infinity,
                      child: ReusableButton2(
                        text: L10n.tr.ok,
                        buttonColor: AppColor.primaryColor2,
                        textColor: AppColor.white,
                        fontSize: sizer.w(16),
                        fontWeight: FontWeight.w700,
                        borderRadius: sizer.w(12),
                        height: sizer.h(50),
                        onTap: () => context.pop(),
                      ),
                    )
                    .animate()
                    .fade(delay: 200.ms)
                    .scale(begin: const Offset(0.9, 0.9)),
              ],
            ),
          ).animate().scale(duration: 200.ms, curve: Curves.easeOutBack).fade(),
    );
  }
}







