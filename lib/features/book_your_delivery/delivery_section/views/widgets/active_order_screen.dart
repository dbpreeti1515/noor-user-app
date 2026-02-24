import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/controller/delivery_orders_controller.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/views/widgets/order_card.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class ActiveOrderScreen extends StatelessWidget {
  ActiveOrderScreen({super.key});

  final DeliveryOrdersController deliveryOrdersController = Get.put(
    DeliveryOrdersController(),
  );

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          OrderCard(
            orderId: 'SEER1002009992112',
            pickupAddress: '2972 Westheimer Rd. Santa Ana, Illinois',
            pickupName: 'Abdullah Noor',
            pickupPhone: '9991239992',
            dropOffAddress: '1901 Thornridge Cir. Shiloh, Hawaii 81063',
            dropOffName: 'Archit Batham',
            dropOffPhone: '989339976',
            statusValue: 0,
            onTap: () {
              context.push(AppRoutes.reviewBooking);
            },
          ),
          OrderCard(
            orderId: 'SEER1002009992112',
            pickupAddress: '2972 Westheimer Rd. Santa Ana, Illinois',
            pickupName: 'Abdullah Noor',
            pickupPhone: '9991239992',
            dropOffAddress: '1901 Thornridge Cir. Shiloh, Hawaii 81063',
            dropOffName: 'Archit Batham',
            dropOffPhone: '989339976',
            statusValue: 1,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
