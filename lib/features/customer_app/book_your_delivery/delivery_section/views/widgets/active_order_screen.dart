import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_section/controller/customer_delivery_orders_controller.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_section/controller/review_booking_screen_controller.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_section/models/delivery_model.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_section/views/widgets/order_card.dart';
import 'package:seer_app/utils/components/empty_state/empty_state_widget.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_json.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/utils.dart';

class ActiveOrderScreen extends StatefulWidget {
  final RxList<DeliveryStatusData> orders;
  final Future<void> Function() onRefresh;
  final Future<void> Function() onLoadMore;

  const ActiveOrderScreen({
    super.key,
    required this.orders,
    required this.onRefresh,
    required this.onLoadMore,
  });

  @override
  State<ActiveOrderScreen> createState() => _ActiveOrderScreenState();
}

class _ActiveOrderScreenState extends State<ActiveOrderScreen> {
  final CustomerDeliveryOrdersController deliveryOrdersController =
      Get.find<CustomerDeliveryOrdersController>();
  final RefreshController _refreshController = RefreshController(
    initialRefresh: false,
  );
  final ScrollController _scrollController = ScrollController();
  final CustomerReviewBookingScreenController reviewBookingScreenController =
      Get.put(CustomerReviewBookingScreenController());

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
      if (deliveryOrdersController.isLoading.value) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: AppShimerEffect.buildOrderListShimmer(context),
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
          idleText: L10n.tr.pullDownToRefresh,
          canLoadingText: "",
          loadingText: L10n.tr.loading,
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
          if (!deliveryOrdersController.isMoreLoading.value) {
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
                          title: L10n.tr.noOrdersFound,
                          description: L10n.tr.noOrdersFoundDescription,
                        ),
                      ),
                    ),
                  ],
                )
                : ListView.builder(
                  controller: _scrollController,
                  itemCount: widget.orders.length,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  itemBuilder: (context, index) {
                    final order = widget.orders[index];
                    return OrderCard(
                      orderId: order.tripuuid ?? 'N/A',
                      pickupAddress: order.pickupLocation?.location ?? 'N/A',
                      pickupName: order.pickupLocation?.name ?? 'N/A',
                      pickupPhone: order.pickupLocation?.phoneNumber ?? 'N/A',
                      deliveryLocations: order.deliveryLocation ?? [],
                      statusValue: OrderUtils.getStatusValue(order.status),
                      onTap: () {
                        reviewBookingScreenController.getOrderDetail(
                          context,
                          order.sId ?? '',
                        );
                      },
                    ).animate().fade(delay: 100.ms).moveY(begin: 100, end: 0);
                  },
                ),
      );
    });
  }
}
