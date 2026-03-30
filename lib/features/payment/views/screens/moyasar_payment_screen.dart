import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:moyasar/moyasar.dart';
import 'package:seer_app/features/payment/controllers/moyasar_payment_controller.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

/// Formats card number as XXXX XXXX XXXX XXXX
// No custom formatters needed as Moyasar CreditCard widget handles them

class MoyasarPaymentScreen extends StatelessWidget {
  final int paymentAmount; // Amount in Halalas
  final String paymentDescription;

  const MoyasarPaymentScreen({
    super.key,
    required this.paymentAmount,
    required this.paymentDescription,
  });

  @override
  Widget build(BuildContext context) {
    // Inject the controller
    final controller = Get.put(MoyasarPaymentController());

    return Scaffold(
      appBar: const SimpleAppbar(
        title: "Secure Payment",
        leadingIcon: Icon(Icons.arrow_back),
      ),
      backgroundColor: AppColor.white,
      body: SafeArea(
        child: Obx(
          () => Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Total Amount Display
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Total to Pay",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                          Text(
                            "${(paymentAmount / 100).toStringAsFixed(2)} SAR",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: AppColor.primaryColor2,
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 30),
                      //
                      // Moyasar CreditCard Widget
                      CreditCard(
                        config: controller.getConfig(
                          paymentAmount,
                          paymentDescription,
                        ),
                        onPaymentResult: (result) => controller.onCardResult(
                          result,
                          context,
                          paymentAmount,
                        ),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),

              // Loading Overlay
              if (controller.isLoading.value)
                Container(
                  color: Colors.black.withOpacity(0.3),
                  child: const Center(child: CircularProgressIndicator()),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
