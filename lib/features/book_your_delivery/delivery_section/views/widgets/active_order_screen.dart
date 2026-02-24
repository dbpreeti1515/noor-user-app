import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/controller/delivery_orders_controller.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/controller/review_booking_screen_controller.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/models/delivery_model.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/views/widgets/order_card.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class ActiveOrderScreen extends StatelessWidget {
  final RxList<DelivertyStatusData> orders;
  final Future<void> Function() onRefresh;
  final Future<void> Function() onLoadMore;

  ActiveOrderScreen({
    super.key,
    required this.orders,
    required this.onRefresh,
    required this.onLoadMore,
  });

  final DeliveryOrdersController deliveryOrdersController =
      Get.find<DeliveryOrdersController>();
  final ReviewBookingScreenController reviewBookingScreenController = Get.put(
    ReviewBookingScreenController(),
  );

  @override
  Widget build(BuildContext context) {
    final AppSizer sizer = AppSizer(context);
    return RefreshIndicator(
      onRefresh: onRefresh,
      color: AppColor.primaryColor2,
      child: Obx(() {
        if (deliveryOrdersController.isLoading.value) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: AppShimerEffect.buildOrderListShimmer(context),
          );
        }

        if (orders.isEmpty) {
          return ListView(
            shrinkWrap: true,
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              SizedBox(
                height: sizer.h(600),
                child: Center(
                  child: Text(
                    'No orders found',
                    style: TextStyle(
                      color: AppColor.primaryColor2,
                      fontSize: sizer.h(16),
                    ),
                  ),
                ),
              ),
            ],
          );
        }

        return NotificationListener<ScrollNotification>(
          onNotification: (ScrollNotification scrollInfo) {
            if (scrollInfo.metrics.pixels >=
                scrollInfo.metrics.maxScrollExtent - 200) {
              onLoadMore();
            }
            return false;
          },
          child: ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: orders.length + 1,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            itemBuilder: (context, index) {
              if (index == orders.length) {
                return Obx(() {
                  return deliveryOrdersController.isMoreLoading.value
                      ? const Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Center(child: CircularProgressIndicator()),
                      )
                      : const SizedBox.shrink();
                });
              }
              final order = orders[index];
              return OrderCard(
                orderId: order.tripuuid ?? 'N/A',
                pickupAddress: order.pickupLocation?.location ?? 'N/A',
                pickupName: order.pickupLocation?.name ?? 'N/A',
                pickupPhone: order.pickupLocation?.phoneNumber ?? 'N/A',
                deliveryLocations: order.deliveryLocation ?? [],
                statusValue: _getStatusValue(order.status),
                onTap: () {
                  reviewBookingScreenController.getOrderDetail(
                    context,
                    order.sId ?? '',
                  );
                  // context.push(AppRoutes.reviewBooking);
                },
              );
            },
          ),
        );
      }),
    );
  }

  int _getStatusValue(String? status) {
    switch (status?.toLowerCase()) {
      case 'active':
        return 0;
      case 'pending':
        return 1;
      case 'completed':
        return 2;
      case 'cancelled':
        return 3;
      case 'expired':
        return 4;
      default:
        return 0;
    }
  }
}
