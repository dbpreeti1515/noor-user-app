import 'package:seer_app/utils/components/tabbar/custom_tabbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/single_driver/booking_section/controllers/bookings_controller.dart';
import 'package:seer_app/features/single_driver/booking_section/views/widgets/booking_trip_widget.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class SingleDriverBookingScreen extends StatefulWidget {
  const SingleDriverBookingScreen({super.key});

  @override
  State<SingleDriverBookingScreen> createState() => _SingleDriverBookingScreenState();
}

class _SingleDriverBookingScreenState extends State<SingleDriverBookingScreen> {
  final BookingsController bookingsController = Get.put(BookingsController());
  
  @override
  void initState() {
    super.initState();
    // Pre-load data if empty
    if (bookingsController.scheduledTrips.isEmpty) {
      bookingsController.getScheduleTrips();
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<String> tabs = [
      L10n.tr.sd_scheduled,
      L10n.tr.sd_completed,
      L10n.tr.sd_cancelled,
    ];
    final List<Widget> tabViews = [
      BookingTripWidget(
        orders: bookingsController.scheduledTrips,
        onRefresh: () => bookingsController.getScheduleTrips(),
        onLoadMore: () => bookingsController.getScheduleTrips(isRefresh: false),
      ),
      BookingTripWidget(
        orders: bookingsController.completedTrips,
        onRefresh: () => bookingsController.getCompletedTrips(),
        onLoadMore: () => bookingsController.getCompletedTrips(isRefresh: false),
      ),
      BookingTripWidget(
        orders: bookingsController.cancelledTrips,
        onRefresh: () => bookingsController.getCancelledTrips(),
        onLoadMore: () => bookingsController.getCancelledTrips(isRefresh: false),
      ),
    ];

    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      appBar: SimpleAppbar(title: L10n.tr.sd_bookings),
      body: CustomTabBar(tabs: tabs.map((e) => Tab(text: e)).toList(), tabViews: tabViews),
    );
  }
}



