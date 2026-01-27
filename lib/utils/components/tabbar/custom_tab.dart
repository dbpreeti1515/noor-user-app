import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
      children: [
        TabBar(
          controller: controller.tabController,
          onTap: controller.changeTab,
          indicatorColor: Colors.black,
          labelColor: AppColor.textBlackColor,
          unselectedLabelColor: AppColor.textColor,
          labelStyle: TextStyle(
            fontSize: sizer.w(17),
            fontWeight: FontWeight.w500,
          ),
          unselectedLabelStyle: TextStyle(
            fontSize: sizer.w(17),
            fontWeight: FontWeight.w500,
          ),
          indicatorWeight: 1,
          indicatorSize: TabBarIndicatorSize.tab,
          dividerColor: AppColor.borderColor.withAlpha((.5 * 255).round()),
          dividerHeight: 2.0,
          tabs: tabs,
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
