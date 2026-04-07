import 'package:seer_app/utils/components/tabbar/custom_tabbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_section/controller/customer_delivery_orders_controller.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_section/views/widgets/active_order_screen.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/tabbar/tab_bar_controller.dart';

class CustomerOrderScreen extends StatefulWidget {
  const CustomerOrderScreen({super.key});

  @override
  State<CustomerOrderScreen> createState() => _CustomerOrderScreenState();
}

class _CustomerOrderScreenState extends State<CustomerOrderScreen> {
  final deliveryOrdersController = Get.put(CustomerDeliveryOrdersController());
  final tabBarController = Get.put(TabBarController());
  Worker? _tabWorker;

  @override
  void initState() {
    super.initState();
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   deliveryOrdersController.getActiveOrders();
    // });

    _tabWorker = ever(tabBarController.selectedIndex, (index) {
      if (index == 0 && deliveryOrdersController.activeOrders.isEmpty) {
        deliveryOrdersController.getActiveOrders();
      } else if (index == 1 &&
          deliveryOrdersController.completedOrders.isEmpty) {
        deliveryOrdersController.getCompletedOrders();
      } else if (index == 2 && deliveryOrdersController.cancelOrders.isEmpty) {
        deliveryOrdersController.getCancelledOrders();
      }
    });
  }

  @override
  void dispose() {
    _tabWorker?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<Tab> tabs = [
      Tab(text: L10n.tr.active),
      Tab(text: L10n.tr.completed),
      Tab(text: L10n.tr.cancel),
    ];

    List<Widget> tabViews = [
      ActiveOrderScreen(
        orders: deliveryOrdersController.activeOrders,
        onRefresh: () => deliveryOrdersController.getActiveOrders(),
        onLoadMore:
            () => deliveryOrdersController.getActiveOrders(isRefresh: false),
      ),
      ActiveOrderScreen(
        orders: deliveryOrdersController.completedOrders,
        onRefresh: () => deliveryOrdersController.getCompletedOrders(),
        onLoadMore:
            () => deliveryOrdersController.getCompletedOrders(isRefresh: false),
      ),
      ActiveOrderScreen(
        orders: deliveryOrdersController.cancelOrders,
        onRefresh: () => deliveryOrdersController.getCancelledOrders(),
        onLoadMore:
            () => deliveryOrdersController.getCancelledOrders(isRefresh: false),
      ),
    ];

    return Scaffold(
      appBar: SimpleAppbar(title: L10n.tr.order),
      body: CustomTabBar(tabs: tabs, tabViews: tabViews),
    );
  }
}
