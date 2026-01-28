import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class SellerRegistrationAppbar extends StatelessWidget
    implements PreferredSizeWidget {
  final int currentIndex;
  final int totalSteps;
  final String? title;

  const SellerRegistrationAppbar({
    super.key,
    required this.currentIndex,
    this.totalSteps = 4,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return AppBar(
      backgroundColor: AppColor.bgColor,
      elevation: 1,
      shadowColor: AppColor.borderColor,
      automaticallyImplyLeading: false,
      centerTitle: true,
      toolbarHeight: sizer.h(101),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(sizer.w(10)),
          bottomRight: Radius.circular(sizer.w(10)),
        ),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => context.pop(),
                icon: const Icon(
                  Icons.arrow_back,
                  color: AppColor.textBlackColor,
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              SizedBox(width: sizer.w(15)),
              MyMontserratText(
                text: title ?? L10n.tr.sellerRegistration,
                color: AppColor.textBlackColor,
                fontSize: sizer.w(20),
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
          SizedBox(height: sizer.h(15)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(totalSteps, (index) {
              return Container(
                margin: EdgeInsets.symmetric(horizontal: sizer.w(4)),
                width: sizer.w(8),
                height: sizer.w(8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color:
                      index <= currentIndex
                          ? const Color(0xFF262626)
                          : const Color(0xFFD9E0E6),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize {
    final screenHeight =
        WidgetsBinding.instance.window.physicalSize.height /
        WidgetsBinding.instance.window.devicePixelRatio;
    return Size.fromHeight(
      screenHeight * 0.12,
    ); // Slightly larger than SimpleAppbar for dots
  }
}
