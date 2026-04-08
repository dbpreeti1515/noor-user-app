import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/features/common/profile_section/views/screens/common_profile_screen.dart';
import 'package:seer_app/features/company_driver/booking_section/views/screens/company_booking_screen.dart';
import 'package:seer_app/features/company_driver/bottom_bar/controller/bottom_bar_controller.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';

class CompanyDriverBottomBarScreen extends StatelessWidget {
  CompanyDriverBottomBarScreen({super.key});

  final DriverBottomBarController controller = Get.put(
    DriverBottomBarController(),
  );

  final List<Widget> pages = [
    CompanyDriverBookingScreen(),
    // ChatListScreen(),
    CommonProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Obx(
      () => Scaffold(
        body: pages[controller.selectedIndex.value],
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: AppColor.black.withAlpha((0.05 * 255).round()),
                blurRadius: sizer.w(15),
                offset: Offset(0, sizer.h(3)),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(sizer.w(30)),
              topRight: Radius.circular(sizer.w(30)),
            ),

            child: Container(
              decoration: BoxDecoration(color: AppColor.white),
              padding: EdgeInsets.symmetric(
                horizontal: sizer.w(20),
                vertical: sizer.h(13),
              ),
              child: Theme(
                data: Theme.of(context).copyWith(
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                ),
                child: BottomNavigationBar(
                  elevation: 0,
                  backgroundColor: Colors.transparent,
                  type: BottomNavigationBarType.fixed,
                  selectedItemColor: AppColor.greenText,
                  unselectedItemColor: Colors.grey,
                  currentIndex: controller.selectedIndex.value,
                  onTap: controller.changeIndex,
                  selectedLabelStyle: GoogleFonts.montserrat(
                    color: AppColor.greenText,
                    fontSize: sizer.w(13),
                    fontWeight: FontWeight.w500,
                  ),
                  unselectedLabelStyle: GoogleFonts.montserrat(
                    color: Colors.grey,
                    fontSize: sizer.w(13),
                    fontWeight: FontWeight.w500,
                  ),
                  items: [
                    BottomNavigationBarItem(
                      icon: Padding(
                        padding: EdgeInsets.only(bottom: sizer.h(5)),
                        child: SvgPicture.asset(
                          controller.selectedIndex.value == 0
                              ? AppSvg.greenDelivery
                              : AppSvg.blackDelivery,
                        ),
                      ),
                      label: L10n.tr.dr_bookings,
                    ),
                    // BottomNavigationBarItem(
                    //   icon: Padding(
                    //     padding: EdgeInsets.only(bottom: sizer.h(5)),
                    //     child: SvgPicture.asset(
                    //       controller.selectedIndex.value == 1
                    //           ? AppSvg.greenChat
                    //           : AppSvg.blackChat,
                    //     ),
                    //   ),
                    //   label: L10n.tr.chat,
                    // ),
                    BottomNavigationBarItem(
                      icon: Padding(
                        padding: EdgeInsets.only(bottom: sizer.h(5)),
                        child: SvgPicture.asset(
                          controller.selectedIndex.value == 1
                              ? AppSvg.greenProfile
                              : AppSvg.blackProfile,
                        ),
                      ),
                      label: L10n.tr.profile,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
