import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:moyasar/moyasar.dart';
import 'package:seer_app/features/payment/services/moyasar_payment_service.dart';

class MoyasarPaymentController extends GetxController {
  final String publishableKey = 'pk_test_add_your_key_here'; // Replace with Live Key later
  final MoyasarPaymentService _paymentService = MoyasarPaymentService();

  // Form Controllers
  final emailController = TextEditingController();
  final cardNumberController = TextEditingController();
  final expiryController = TextEditingController(); // Format: MM/YY
  final cvcController = TextEditingController();
  final cardholderNameController = TextEditingController();
  
  // Billing Address Controllers
  final address1Controller = TextEditingController();
  final address2Controller = TextEditingController();
  final suburbController = TextEditingController();
  final cityController = TextEditingController();
  final postalCodeController = TextEditingController();
  final stateController = TextEditingController();
  
  final RxString selectedCountry = 'USA'.obs;
  final RxBool isLoading = false.obs;

  @override
  void onClose() {
    emailController.dispose();
    cardNumberController.dispose();
    expiryController.dispose();
    cvcController.dispose();
    cardholderNameController.dispose();
    address1Controller.dispose();
    address2Controller.dispose();
    suburbController.dispose();
    cityController.dispose();
    postalCodeController.dispose();
    stateController.dispose();
    super.onClose();
  }

  // Unified Payment Config
  PaymentConfig getConfig(int amount, String description) {
    return PaymentConfig(
      publishableApiKey: publishableKey,
      amount: amount, // amount in halalas
      description: description,
      metadata: const {'source': 'seer_app_flutter', 'type': 'custom_checkout'},
      creditCard: CreditCardConfig(saveCard: false, manual: false),
      applePay: ApplePayConfig(
        merchantId: 'merchant.com.dummy.id', // Dummy
        label: 'Seer App Payment',
        manual: false,
        saveCard: false, // Required by Moyasar SDK
      ),
      samsungPay: SamsungPayConfig(
        serviceId: 'dummy_service_id', // Dummy
        merchantName: 'Seer App Payment',
        manual: false,
      ),
    );
  }

  // Handle Apple Pay submit inside the unified callback
  void onApplePayResult(dynamic result, BuildContext context, int amount) {
    _handlePaymentResult(result, context, amount);
  }

  // Handle Samsung Pay submit
  void onSamsungPayResult(dynamic result, BuildContext context, int amount) {
    _handlePaymentResult(result, context, amount);
  }

  // Process manual card payment
  Future<void> submitCardPayment(BuildContext context, int amount, String description) async {
    if (cardNumberController.text.isEmpty || expiryController.text.isEmpty || cvcController.text.isEmpty) {
      Get.snackbar('Error', 'Please fill in all card details', snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.redAccent, colorText: Colors.white);
      return;
    }

    final expiryParts = expiryController.text.split('/');
    if (expiryParts.length != 2) {
      Get.snackbar('Error', 'Invalid Expiration Format (MM/YY)', snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.redAccent, colorText: Colors.white);
      return;
    }

    isLoading.value = true;

    try {
      final config = getConfig(amount, description);
      final source = CardPaymentRequestSource(
        creditCardData: CardFormModel(
          name: cardholderNameController.text.isNotEmpty ? cardholderNameController.text : 'Unknown',
          number: cardNumberController.text.replaceAll(' ', ''),
          month: expiryParts[0].trim(),
          year: '20${expiryParts[1].trim()}', // Assuming format MM/YY
          cvc: cvcController.text,
        ),
        tokenizeCard: false,
        manualPayment: false,
      );

      final paymentRequest = PaymentRequest(config, source);
      
      final result = await Moyasar.pay(
        apiKey: config.publishableApiKey,
        paymentRequest: paymentRequest,
      );

      if (context.mounted) {
         _handlePaymentResult(result, context, amount);
      }
    } catch (e) {
      log('Payment submission error: $e');
      if (context.mounted) {
        Get.snackbar('Payment Error', e.toString(), snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.redAccent, colorText: Colors.white);
      }
    } finally {
      isLoading.value = false;
    }
  }

  void _handlePaymentResult(dynamic result, BuildContext context, int amount) async {
    if (result is PaymentResponse) {
      log("Payment ID: ${result.id} - Status: ${result.status}");
      final statusString = result.status.toString().toLowerCase();
      
      if (statusString.contains('paid') || statusString.contains('authorized')) {
        isLoading.value = true;
        
        // Verify via backend service
        final success = await _paymentService.verifyPaymentOnBackend(
          paymentId: result.id,
          status: result.status.name,
          amount: amount,
          additionalData: {
            'email': emailController.text,
            'country': selectedCountry.value,
            'address_line_1': address1Controller.text,
            'address_line_2': address2Controller.text,
            'suburb': suburbController.text,
            'city': cityController.text,
            'postal_code': postalCodeController.text,
            'state': stateController.text,
          },
        );

        isLoading.value = false;

        if (success) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Payment completed and verified successfully!"),
                backgroundColor: Colors.green,
              ),
            );
            Future.delayed(const Duration(seconds: 1), () {
              if (context.mounted) Navigator.pop(context, true);
            });
          }
        } else {
          if (context.mounted) {
             Get.snackbar('Verification Failed', 'Payment succeeded but backend verification failed.', snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.orange, colorText: Colors.white);
          }
        }
        return;
      }
    }
    
    log("Payment Error or Cancellation: $result");
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Payment was not completed or failed."),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }
}
