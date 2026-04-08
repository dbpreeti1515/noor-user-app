import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:moyasar/moyasar.dart';
import 'package:seer_app/features/customer_app/payment/services/moyasar_payment_service.dart';

class MoyasarPaymentController extends GetxController {
  final String publishableKey =
      'pk_test_U38gMHTgVv4wYCd35Zk1JSEd1ZyMYyA9oQ7T4rKa'; // Replace with Live Key later
  final MoyasarPaymentService _paymentService = MoyasarPaymentService();

  final RxBool isLoading = false.obs;

  // Unified Payment Config for Credit Card only
  PaymentConfig getConfig(int amount, String description) {
    return PaymentConfig(
      publishableApiKey: publishableKey,
      amount: amount, // amount in halalas
      description: description,
      metadata: const {
        'source': 'seer_app_flutter',
        'type': 'standard_checkout',
      },
      creditCard: CreditCardConfig(saveCard: false, manual: false),
    );
  }

  // Handle card result from CreditCard widget
  void onCardResult(dynamic result, BuildContext context, int amount) {
    _handlePaymentResult(result, context, amount);
  }

  void _handlePaymentResult(
    dynamic result,
    BuildContext context,
    int amount,
  ) async {
    if (result is PaymentResponse) {
      log("--- Moyasar Payment Response ---");
      log("ID: ${result.id}");
      log("Status: ${result.status}");
      log("Amount: ${result.amount}");

      log("All Result Data: ${result.toJson()}");
      log("--------------------------------");

      final statusString = result.status.toString().toLowerCase();

      if (statusString.contains('paid') ||
          statusString.contains('authorized') ||
          statusString.contains('captured')) {
        isLoading.value = true;

        // Verify via backend service
        final verificationResult = await _paymentService.verifyPaymentOnBackend(
          paymentId: result.id,
          status: result.status.name,
          amount: amount,
          additionalData: {},
        );

        isLoading.value = false;

        if (verificationResult.success) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(verificationResult.message),
                backgroundColor: Colors.green,
              ),
            );
            Future.delayed(const Duration(seconds: 1), () {
              if (context.mounted) Navigator.pop(context, true);
            });
          }
        } else {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(verificationResult.message),
                backgroundColor: Colors.orange,
              ),
            );
          }
        }
        return;
      }
    }

    // Safely logging the error
    String errorMessage = "Payment was not completed or failed.";
    if (result is PaymentResponse) {
      errorMessage = "Payment Status: ${result.status}";
    } else if (result is Map && result.containsKey('message')) {
      errorMessage = result['message'];
    } else {
      try {
        // Check if result has message property or similar (like ValidationError)
        errorMessage = (result as dynamic).message ?? errorMessage;
      } catch (_) {
        errorMessage = result.toString();
      }
    }

    log("Payment Error or Cancellation Trace: $errorMessage");
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }
}
