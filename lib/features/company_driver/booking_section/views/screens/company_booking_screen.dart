import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/common/common_controllers/current_user_controller.dart';
import 'package:seer_app/features/company_driver/booking_section/controllers/company_bookings_controller.dart';
import 'package:seer_app/features/company_driver/booking_section/views/widgets/comapny_booking_trip_widget.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/tabbar/custom_tab.dart';
import 'package:seer_app/utils/components/tabbar/tab_bar_controller.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class CompanyDriverBookingScreen extends StatefulWidget {
  const CompanyDriverBookingScreen({super.key});

  @override
  State<CompanyDriverBookingScreen> createState() =>
      _CompanyDriverBookingScreenState();
}

class _CompanyDriverBookingScreenState
    extends State<CompanyDriverBookingScreen> {
  final CompanyBookingsController controller = Get.put(
    CompanyBookingsController(),
  );
  final TabBarController tabBarController = Get.put(TabBarController());
  Worker? _tabWorker;

  @override
  void initState() {
    super.initState();
    // Load tab data lazily when the user switches tabs.
    _tabWorker = ever(tabBarController.selectedIndex, (index) {
      if (controller.isLoading.value) return;

      if (index == 0 && controller.scheduledTrips.isEmpty) {
        controller.getScheduleTrips();
      } else if (index == 1 && controller.completedTrips.isEmpty) {
        controller.getCompletedTrips();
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
    final sizer = AppSizer(context);
    Get.put(CurrentUserController());

    // Scheduled and Completed only (no cancelled trips)
    final tabs = [L10n.tr.dr_scheduledTrips, L10n.tr.dr_completedTrips];
    final tabViews = [
      CompanyBookingTripWidget(
        orders: controller.scheduledTrips,
        onRefresh: () => controller.getScheduleTrips(isRefresh: true),
        onLoadMore: () => controller.getScheduleTrips(isRefresh: false),
      ),
      CompanyBookingTripWidget(
        orders: controller.completedTrips,
        onRefresh: () => controller.getCompletedTrips(isRefresh: true),
        onLoadMore: () => controller.getCompletedTrips(isRefresh: false),
      ),
    ];

    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      appBar: SimpleAppbar(title: L10n.tr.dr_bookings),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: sizer.h(20)),
            Expanded(child: TripsTabBar(tabs: tabs, tabViews: tabViews)),
          ],
        ),
      ),
    );
  }
}
