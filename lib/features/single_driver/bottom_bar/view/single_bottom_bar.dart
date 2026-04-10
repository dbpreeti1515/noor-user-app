import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/features/common/profile_section/views/screens/common_profile_screen.dart';
import 'package:seer_app/features/single_driver/booking_section/views/screens/single_booking_screen.dart';
import 'package:seer_app/features/single_driver/bottom_bar/controller/bottom_bar_controller.dart';
import 'package:seer_app/features/single_driver/earning_section/views/screens/wallet_screen.dart';
import 'package:seer_app/features/single_driver/home_section/views/screens/single_driver_home_screen.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class SingleBottomBarScreen extends StatelessWidget {
  final BottomBarController controller = Get.put(BottomBarController());
  SingleBottomBarScreen({super.key});

  final List<Widget> pages = [
    SingleDriverHomeScreen(),
    SingleDriverBookingScreen(),
    WalletScreen(),
    CommonProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Obx(
      () => Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          splashFactory: NoSplash.splashFactory,
        ),
        child: Scaffold(
          body: pages[controller.selectedIndex.value],
          bottomNavigationBar: Container(
            padding: EdgeInsets.symmetric(vertical: sizer.h(8)),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.grey.shade300, width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(sizer.w(24)),
                topRight: Radius.circular(sizer.w(24)),
              ),
              child: BottomNavigationBar(
                type: BottomNavigationBarType.fixed,
                backgroundColor: Colors.white,
                selectedItemColor: AppColor.greenText,
                unselectedItemColor: Colors.grey,
                selectedLabelStyle: GoogleFonts.montserrat(
                  color: AppColor.greenText,
                  fontSize: sizer.w(12),
                  height: sizer.w(2),
                  fontWeight: FontWeight.w500,
                ),
                unselectedLabelStyle: GoogleFonts.montserrat(
                  color: AppColor.sheltenGrey,
                  fontSize: sizer.w(12),
                  fontWeight: FontWeight.w500,
                ),

                currentIndex: controller.selectedIndex.value,
                onTap: (index) {
                  controller.changeIndex(index);
                },
                items: [
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      controller.selectedIndex.value == 0
                          ? AppSvg.greenHome
                          : AppSvg.blackHome,
                    ),
                    label: L10n.tr.home,
                  ),
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      controller.selectedIndex.value == 1
                          ? AppSvg.greenDelivery
                          : AppSvg.blackDelivery,
                    ),
                    label: L10n.tr.dr_bookings,
                  ),
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      controller.selectedIndex.value == 2
                          ? AppSvg.greenEarning
                          : AppSvg.blackEarning,
                    ),
                    label: L10n.tr.sd_earning,
                  ),
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      controller.selectedIndex.value == 3
                          ? AppSvg.greenProfile
                          : AppSvg.blackProfile,
                    ),
                    label: L10n.tr.profile,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
