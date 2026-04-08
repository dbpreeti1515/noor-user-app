import 'package:seer_app/utils/components/tabbar/custom_tabbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/single_driver/booking_section/controllers/single_bookings_controller.dart';
import 'package:seer_app/features/single_driver/booking_section/views/widgets/single_booking_trip_widget.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/tabbar/tab_bar_controller.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class SingleDriverBookingScreen extends StatefulWidget {
  const SingleDriverBookingScreen({super.key});

  @override
  State<SingleDriverBookingScreen> createState() =>
      _SingleDriverBookingScreenState();
}

class _SingleDriverBookingScreenState extends State<SingleDriverBookingScreen> {
  final SingleBookingsController bookingsController = Get.put(
    SingleBookingsController(),
  );
  final tabBarController = Get.put(TabBarController());
  Worker? _tabWorker;

  @override
  void initState() {
    super.initState();
    _tabWorker = ever(tabBarController.selectedIndex, (index) {
      if (index == 0 && bookingsController.scheduledTrips.isEmpty) {
        bookingsController.getScheduleTrips();
      } else if (index == 1 && bookingsController.completedTrips.isEmpty) {
        bookingsController.getCompletedTrips();
      } else if (index == 2 && bookingsController.cancelledTrips.isEmpty) {
        bookingsController.getCancelledTrips();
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
    final List<String> tabs = [
      L10n.tr.sd_scheduled,
      L10n.tr.completed,
      L10n.tr.cancelled,
    ];
    final List<Widget> tabViews = [
      SingleBookingTripWidget(
        orders: bookingsController.scheduledTrips,
        onRefresh: () => bookingsController.getScheduleTrips(),
        onLoadMore: () => bookingsController.getScheduleTrips(isRefresh: false),
      ),
      SingleBookingTripWidget(
        orders: bookingsController.completedTrips,
        onRefresh: () => bookingsController.getCompletedTrips(),
        onLoadMore:
            () => bookingsController.getCompletedTrips(isRefresh: false),
      ),
      SingleBookingTripWidget(
        orders: bookingsController.cancelledTrips,
        onRefresh: () => bookingsController.getCancelledTrips(),
        onLoadMore:
            () => bookingsController.getCancelledTrips(isRefresh: false),
      ),
    ];

    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      appBar: SimpleAppbar(title: L10n.tr.dr_bookings),
      body: CustomTabBar(
        tabs: tabs.map((e) => Tab(text: e)).toList(),
        tabViews: tabViews,
      ),
    );
  }
}
