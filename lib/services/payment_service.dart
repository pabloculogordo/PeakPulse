import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import '../config/stripe_config.dart';

class PaymentService {
  // Singleton pattern
  static final PaymentService _instance = PaymentService._internal();
  factory PaymentService() => _instance;
  PaymentService._internal();

  Future<void> initPaymentSheet({
    required String amount,
    required String currency,
    required String customerId,
  }) async {
    try {
      // 1. Create payment intent on the server
      // In a real app, you would call your backend here
      final paymentData = await _createPaymentIntent(amount, currency);

      // 2. Initialize the payment sheet
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: paymentData['clientSecret'],
          merchantDisplayName: 'PeakPulse',
          customerId: customerId,
          // customerEphemeralKeySecret: paymentData['ephemeralKey'],
          style: ThemeMode.dark,
          appearance: const PaymentSheetAppearance(
            colors: PaymentSheetAppearanceColors(
              primary: Color(0xFFFF5252), // AppTheme.orange
            ),
          ),
        ),
      );
    } catch (e) {
      debugPrint('Error initializing payment sheet: $e');
      rethrow;
    }
  }

  Future<void> presentPaymentSheet() async {
    try {
      await Stripe.instance.presentPaymentSheet();
    } catch (e) {
      debugPrint('Error presenting payment sheet: $e');
      rethrow;
    }
  }

  // Mock function to simulate backend call
  Future<Map<String, String>> _createPaymentIntent(
    String amount,
    String currency,
  ) async {
    // START: Mock implementation
    // In production, REPLACE this with a real HTTP call to your backend
    // which talks to Stripe API to create a PaymentIntent.

    // Simulating network delay
    await Future.delayed(const Duration(seconds: 1));

    // NOTE: This will fail in a real scenario because these are placeholder credentials.
    // You MUST provide a real Client Secret from your backend.
    if (StripeConfig.publishableKey.startsWith('pk_test_')) {
      debugPrint('⚠️ WARNING: using mock payment intent secrets.');
      return {
        'clientSecret': 'pi_mock_secret_123456',
        'ephemeralKey': 'ek_mock_secret_123456',
      };
    }

    throw Exception('Backend required for real payments');
    // END: Mock implementation
  }
}
