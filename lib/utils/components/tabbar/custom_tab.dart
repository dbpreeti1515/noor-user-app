import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/utils/components/tabbar/tab_bar_controller.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class CustomTabBar extends StatelessWidget {
  final controller = Get.put(TabBarController());
  final List<Tab> tabs;
  final List<Widget> tabViews;

  CustomTabBar({super.key, required this.tabs, required this.tabViews});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: sizer.w(16),
            vertical: sizer.w(10),
          ),
          child: Container(
            decoration: BoxDecoration(
              color: AppColor.textfieldColor.withValues(alpha: .1),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(sizer.w(8)),
                topRight: Radius.circular(sizer.w(8)),
              ),
            ),
            child: TabBar(
              controller: controller.tabController,
              onTap: controller.changeTab,
              indicator: BoxDecoration(
                color: AppColor.greenText.withValues(alpha: .05),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(sizer.w(8)),
                  topRight: Radius.circular(sizer.w(8)),
                ),
                border: Border(
                  bottom: BorderSide(color: AppColor.greenText, width: 2),
                ),
              ),
              labelColor: AppColor.black,
              unselectedLabelColor: AppColor.textColor,
              labelStyle: GoogleFonts.montserrat(
                fontSize: sizer.w(16),
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelStyle: GoogleFonts.montserrat(
                fontSize: sizer.w(16),
                fontWeight: FontWeight.w600,
                color: AppColor.black,
              ),
              indicatorColor: AppColor.redAlert,
              indicatorWeight: 1,
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.transparent,
              dividerHeight: 2.0,
              tabs: tabs,
            ),
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: controller.tabController,
            children: tabViews,
          ),
        ),
      ],
    );
  }
}



