import 'dart:developer';

class PaymentVerificationResult {
  final bool success;
  final String message;
  final String? orderId;

  PaymentVerificationResult({
    required this.success,
    required this.message,
    this.orderId,
  });
}

class MoyasarPaymentService {
  // TODO: Replace with your actual backend URL later
  final String _baseUrl = 'https://your-api-domain.com/api';

  /// Verifies a Moyasar payment on your backend and updates the order status.
  Future<PaymentVerificationResult> verifyPaymentOnBackend({
    required String paymentId,
    required String status,
    required int amount,
    required Map<String, dynamic> additionalData,
  }) async {
    try {
      log('--- Initiating Backend Verification ---');
      log('Payment ID: $paymentId');
      log('Amount: $amount');

      // In a real scenario, you would perform an HTTP POST request here:
      /*
      final response = await http.post(
        Uri.parse('$_baseUrl/payments/verify/moyasar'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'payment_id': paymentId,
          'status': status,
          'amount': amount,
          ...additionalData,
        }),
      );
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return PaymentVerificationResult(
          success: true, 
          message: data['message'] ?? 'Payment verified successfully.',
          orderId: data['order_id'],
        );
      }
      */

      // Mocking the backend response for now
      await Future.delayed(const Duration(seconds: 2)); 
      
      log('Backend Verification Success (Mock)');
      return PaymentVerificationResult(
        success: true,
        message: 'Payment verified successfully on backend.',
        orderId: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
      );
    } catch (e) {
      log('Error verifying payment on backend: $e');
      return PaymentVerificationResult(
        success: false,
        message: 'Backend verification failed: $e',
      );
    }
  }
}
