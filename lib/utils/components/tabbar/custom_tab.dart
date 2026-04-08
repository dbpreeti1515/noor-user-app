import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/utils/components/tabbar/tab_bar_controller.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class TripsTabBar extends StatelessWidget {
  final List<String> tabs;
  final List<Widget> tabViews;

  TripsTabBar({super.key, required this.tabs, required this.tabViews});

  final TabBarController controller = Get.put(TabBarController());

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Obx(
      () => Column(
        children: [
          Container(
            height: sizer.w(44),
            width: sizer.w(382),
            margin: EdgeInsets.symmetric(horizontal: sizer.w(20)),
            decoration: BoxDecoration(
              color: AppColor.chatContainer,
              borderRadius: BorderRadius.circular(sizer.w(13)),
            ),
            child: Row(
              children: List.generate(tabs.length, (index) {
                final isSelected = controller.selectedIndex.value == index;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => controller.changeTab(index),
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color:
                            isSelected
                                ? AppColor.greenText
                                : Colors.transparent,
                        borderRadius: BorderRadius.circular(sizer.w(6)),
                      ),
                      child: MyMontserratText(
                        text: tabs[index],
                        color:
                            isSelected ? AppColor.white : AppColor.transBlack,
                        fontSize: sizer.w(16),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          SizedBox(height: sizer.h(16)),
          Expanded(child: tabViews[controller.selectedIndex.value]),
        ],
      ),
    );
  }
}
