import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:moyasar/moyasar.dart';
import 'package:seer_app/features/payment/controllers/moyasar_payment_controller.dart';
import 'package:seer_app/features/payment/views/widgets/custom_payment_text_field.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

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

                      // Contact Information
                      const Text(
                        "Contact information",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 10),
                      CustomPaymentTextField(
                        hintText: "Email",
                        controller: controller.emailController,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 24),

                      // Digital Wallets Setup
                      const Text(
                        "Payment method",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (Platform.isIOS)
                        ApplePay(
                          config: controller.getConfig(
                            paymentAmount,
                            paymentDescription,
                          ),
                          onPaymentResult:
                              (result) => controller.onApplePayResult(
                                result,
                                context,
                                paymentAmount,
                              ),
                        )
                      else if (Platform.isAndroid)
                        SamsungPay(
                          config: controller.getConfig(
                            paymentAmount,
                            paymentDescription,
                          ),
                          onPaymentResult:
                              (result) => controller.onSamsungPayResult(
                                result,
                                context,
                                paymentAmount,
                              ),
                        ),
                      if (Platform.isIOS || Platform.isAndroid)
                        const SizedBox(height: 16),
                      if (Platform.isIOS || Platform.isAndroid)
                        Row(
                          children: [
                            Expanded(
                              child: Divider(color: Colors.grey.shade300),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Text(
                                "Or pay with card",
                                style: TextStyle(
                                  color: Colors.black45,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Divider(color: Colors.grey.shade300),
                            ),
                          ],
                        ),
                      if (Platform.isIOS || Platform.isAndroid)
                        const SizedBox(height: 16),

                      // Card Information
                      const Text(
                        "Card information",
                        style: TextStyle(fontSize: 13, color: Colors.black87),
                      ),
                      const SizedBox(height: 8),
                      // Card Box
                      Container(
                        decoration: BoxDecoration(
                          color: AppColor.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Column(
                          children: [
                            // Card Number Row
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              child: TextField(
                                controller: controller.cardNumberController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  hintText: "Card number",
                                  hintStyle: TextStyle(
                                    color: Colors.grey.shade500,
                                    fontSize: 14,
                                  ),
                                  border: InputBorder.none,
                                  suffixIcon: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        // Simple representation of card logos
                                        Icon(
                                          Icons.credit_card,
                                          color: Colors.blue.shade800,
                                          size: 20,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Divider(height: 1, color: Colors.grey.shade300),
                            // Expiry and CVC Row
                            Row(
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                    child: TextField(
                                      controller: controller.expiryController,
                                      keyboardType: TextInputType.datetime,
                                      decoration: InputDecoration(
                                        hintText: "MM / YY",
                                        hintStyle: TextStyle(
                                          color: Colors.grey.shade500,
                                          fontSize: 14,
                                        ),
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  width: 1,
                                  height: 48,
                                  color: Colors.grey.shade300,
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                    child: TextField(
                                      controller: controller.cvcController,
                                      keyboardType: TextInputType.number,
                                      obscureText: true,
                                      decoration: InputDecoration(
                                        hintText: "CVC",
                                        hintStyle: TextStyle(
                                          color: Colors.grey.shade500,
                                          fontSize: 14,
                                        ),
                                        border: InputBorder.none,
                                        suffixIcon: Icon(
                                          Icons.credit_score,
                                          color: Colors.grey.shade400,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Cardholder Name
                      const Text(
                        "Cardholder name",
                        style: TextStyle(fontSize: 13, color: Colors.black87),
                      ),
                      const SizedBox(height: 8),
                      CustomPaymentTextField(
                        hintText: "Full name on card",
                        controller: controller.cardholderNameController,
                      ),
                      const SizedBox(height: 24),

                      // Country or Region (Billing Address)
                      const Text(
                        "Country or region",
                        style: TextStyle(fontSize: 13, color: Colors.black87),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColor.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Column(
                          children: [
                            // Country Dropdown
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  isExpanded: true,
                                  value: controller.selectedCountry.value,
                                  icon: const Icon(Icons.keyboard_arrow_down),
                                  items:
                                      [
                                        'USA',
                                        'Saudi Arabia',
                                        'UAE',
                                        'India',
                                        'UK',
                                      ].map((String value) {
                                        return DropdownMenuItem<String>(
                                          value: value,
                                          child: Text(
                                            value,
                                            style: const TextStyle(
                                              fontSize: 14,
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                  onChanged: (newValue) {
                                    if (newValue != null) {
                                      controller.selectedCountry.value =
                                          newValue;
                                    }
                                  },
                                ),
                              ),
                            ),
                            Divider(height: 1, color: Colors.grey.shade300),
                            // Address 1
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              child: TextField(
                                controller: controller.address1Controller,
                                decoration: InputDecoration(
                                  hintText: "Address line 1",
                                  hintStyle: TextStyle(
                                    color: Colors.grey.shade500,
                                    fontSize: 14,
                                  ),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                            Divider(height: 1, color: Colors.grey.shade300),
                            // Address 2
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              child: TextField(
                                controller: controller.address2Controller,
                                decoration: InputDecoration(
                                  hintText: "Address line 2",
                                  hintStyle: TextStyle(
                                    color: Colors.grey.shade500,
                                    fontSize: 14,
                                  ),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                            Divider(height: 1, color: Colors.grey.shade300),
                            // Suburb
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              child: TextField(
                                controller: controller.suburbController,
                                decoration: InputDecoration(
                                  hintText: "Suburb",
                                  hintStyle: TextStyle(
                                    color: Colors.grey.shade500,
                                    fontSize: 14,
                                  ),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                            Divider(height: 1, color: Colors.grey.shade300),
                            // City and Postal
                            Row(
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                    child: TextField(
                                      controller: controller.cityController,
                                      decoration: InputDecoration(
                                        hintText: "City",
                                        hintStyle: TextStyle(
                                          color: Colors.grey.shade500,
                                          fontSize: 14,
                                        ),
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  width: 1,
                                  height: 48,
                                  color: Colors.grey.shade300,
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                    child: TextField(
                                      controller:
                                          controller.postalCodeController,
                                      keyboardType: TextInputType.number,
                                      decoration: InputDecoration(
                                        hintText: "Postal code",
                                        hintStyle: TextStyle(
                                          color: Colors.grey.shade500,
                                          fontSize: 14,
                                        ),
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Divider(height: 1, color: Colors.grey.shade300),
                            // State
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              child: TextField(
                                controller: controller.stateController,
                                decoration: InputDecoration(
                                  hintText: "State",
                                  hintStyle: TextStyle(
                                    color: Colors.grey.shade500,
                                    fontSize: 14,
                                  ),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Pay Button
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueAccent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            elevation: 0,
                          ),
                          onPressed: () {
                            // Dismiss keyboard
                            FocusScope.of(context).unfocus();
                            controller.submitCardPayment(
                              context,
                              paymentAmount,
                              paymentDescription,
                            );
                          },
                          child: const Text(
                            "Pay",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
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
