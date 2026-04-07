import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/utils/components/tabbar/tab_bar_controller.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class CustomTabBar extends StatelessWidget {
  final List<Tab> tabs;
  final List<Widget> tabViews;

  CustomTabBar({super.key, required this.tabs, required this.tabViews});

  final TabBarController controller = Get.put(TabBarController());

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: sizer.w(16),
            vertical: sizer.w(16),
          ),
          child: Container(
            decoration: BoxDecoration(
              color: AppColor.chatContainer,
              borderRadius: BorderRadius.circular(sizer.w(8)),
            ),
            child: TabBar(
              controller: controller.tabController,
              onTap: (index) => controller.changeTab(index),
              indicator: BoxDecoration(
                color: AppColor.greenText,
                borderRadius: BorderRadius.circular(sizer.w(8)),
              ),
              labelColor: AppColor.white,
              unselectedLabelColor: AppColor.textColor,
              labelStyle: GoogleFonts.montserrat(
                fontSize: sizer.w(15),
                fontWeight: FontWeight.w500,
              ),
              unselectedLabelStyle: GoogleFonts.montserrat(
                fontSize: sizer.w(15),
                fontWeight: FontWeight.w500,
                color: AppColor.shelterBlack,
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


