import 'package:flutter/material.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/tabbar/custom_tab.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // List of Tabs
    List<Tab> tabs = const [Tab(text: 'Active'), Tab(text: 'Completed')];

    // List of Tab Views
    List<Widget> tabViews = [
      Center(
        child: MyMontserratText(
          text: "Active Orders",
          color: AppColor.textBlackColor,
          fontWeight: FontWeight.normal,
        ),
      ),
      Center(
        child: MyMontserratText(
          text: "Completed Orders",
          color: AppColor.textBlackColor,
          fontWeight: FontWeight.normal,
        ),
      ),
    ];

    return Scaffold(
      appBar: SimpleAppbar(title: 'Order'),
      body: CustomTabBar(tabs: tabs, tabViews: tabViews),
    );
  }
}
