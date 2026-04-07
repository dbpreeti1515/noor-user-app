import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/single_driver/booking_section/controllers/booking_detail_controller.dart';
import 'package:seer_app/features/single_driver/booking_section/controllers/bookings_controller.dart';
import 'package:seer_app/data/models/driver/booking_trips_model.dart';
import 'package:seer_app/features/single_driver/booking_section/views/widgets/trip_container.dart';
import 'package:seer_app/utils/components/empty_state/empty_state_widget.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_images.dart';
import 'package:seer_app/utils/constants/app_json.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/utils.dart';

class BookingTripWidget extends StatefulWidget {
  final RxList<BookingData> orders;
  final Future<void> Function() onRefresh;
  final Future<void> Function() onLoadMore;

  const BookingTripWidget({
    super.key,
    required this.orders,
    required this.onRefresh,
    required this.onLoadMore,
  });

  @override
  State<BookingTripWidget> createState() => _BookingTripWidgetState();
}

class _BookingTripWidgetState extends State<BookingTripWidget> {
  final BookingsController controller = Get.find<BookingsController>();
  final BookingDetailController bookingDetailController = Get.put(
    BookingDetailController(),
  );
  final ScrollController _scrollController = ScrollController();

  final RefreshController _refreshController = RefreshController(
    initialRefresh: false,
  );

  @override
  void dispose() {
    _refreshController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppSizer sizer = AppSizer(context);

    return Obx(() {
      if (controller.isLoading.value) {
        return ListView.separated(
          padding: EdgeInsets.symmetric(horizontal: sizer.w(16)),
          scrollDirection: Axis.vertical,
          itemCount: 6,
          separatorBuilder: (_, __) => SizedBox(height: sizer.h(16)),
          itemBuilder: (context, index) {
            return TripContainer(isLoading: true);
          },
        );
      }

      return SmartRefresher(
        controller: _refreshController,
        enablePullDown: true,
        enablePullUp: true,
        header: CustomHeader(
          height: 90,
          builder: (_, __) {
            return Center(
              child: Lottie.asset(AppJson.refreshTruck, height: 70),
            );
          },
        ),
        footer: ClassicFooter(
          canLoadingIcon: null,
          failedIcon: null,
          idleIcon: null,
          loadingIcon: CircularProgressIndicator(color: AppColor.primaryColor2),
          // idleText: L10n.tr.sd_pullDownToRefresh,
          idleText: "",
          canLoadingText: "",
          loadingText: L10n.tr.sd_loading,
          noDataText: "",
          failedText: "",
          textStyle: GoogleFonts.montserrat(
            color: AppColor.textGrey,
            fontSize: sizer.w(14),
          ),
        ),
        onRefresh: () async {
          await widget.onRefresh();
          _refreshController.refreshCompleted();
        },
        onLoading: () async {
          if (!controller.isMoreLoading.value) {
            await widget.onLoadMore();
          }
          _refreshController.loadComplete();
        },
        child:
            widget.orders.isEmpty
                ? ListView(
                  children: [
                    SizedBox(
                      height: sizer.h(600),
                      child: Center(
                        child: EmptyStateWidget(
                          iconPath: AppSvg.noProduct,
                          title: L10n.tr.sd_noTripFound,
                          description: L10n.tr.sd_noTripFoundDescription,
                        ),
                      ),
                    ),
                  ],
                )
                : ListView.separated(
                  controller: _scrollController,
                  itemCount: widget.orders.length,
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(height: sizer.h(15.05));
                  },
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  itemBuilder: (context, index) {
                    final booking = widget.orders[index];
                    return InkWell(
                      onTap: () {
                        bookingDetailController.getBookingDetail(
                          booking.id ?? '',
                          context,
                        );
                      },
                      child: TripContainer(
                        tagText:
                            booking.status == "in_delivery"
                                ? L10n.tr.sd_inDelivery
                                : booking.status == "accepted"
                                ? L10n.tr.sd_accepted
                                : booking.status == "completed"
                                ? L10n.tr.sd_completed
                                : booking.status == "cancelled"
                                ? L10n.tr.sd_cancelled
                                : booking.status,
                        tripId: booking.tripuuid ?? "",
                        tagColor: ColorUtils.getStatusValue(booking.status),
                        imageUrl:
                            (booking.customerProfilePicture?.isNotEmpty ??
                                    false)
                                ? booking.customerProfilePicture!
                                : AppImages.profileDummy,
                        name: booking.customerName ?? "",
                        number: booking.customerPhoneNumber ?? "",
                        address: booking.pickupLocation?.location ?? "",
                      ),
                    ).animate().fade(delay: 100.ms).moveY(begin: 100, end: 0);
                  },
                ),
      );
    });
  }
}












