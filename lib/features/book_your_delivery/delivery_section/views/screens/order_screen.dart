import 'package:flutter/material.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/views/widgets/active_order_screen.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/tabbar/custom_tab.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // List of Tabs
    List<Tab> tabs = [Tab(text: L10n.tr.active), Tab(text: L10n.tr.completed)];

    // List of Tab Views
    List<Widget> tabViews = [
      ActiveOrderScreen(),
      Center(
        child: MyMontserratText(
          text: L10n.tr.completedOrders,
          color: AppColor.textBlackColor,
          fontWeight: FontWeight.normal,
        ),
      ),
    ];

    return Scaffold(
      appBar: SimpleAppbar(title: L10n.tr.order),
      body: CustomTabBar(tabs: tabs, tabViews: tabViews),
    );
  }
}
