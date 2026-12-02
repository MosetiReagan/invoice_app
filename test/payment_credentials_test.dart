import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_pos/payment_credentials.dart';

void main() {
  test(
    'online payments remain disabled until server checkout is available',
    () {
      expect(onlinePaymentsEnabled, isFalse);
      expect(usePaypal, isFalse);
      expect(usePaystack, isFalse);
      expect(usePaytm, isFalse);
      expect(useRazorpay, isFalse);
      expect(useFlutterwave, isFalse);
      expect(useStripe, isFalse);
      expect(useTap, isFalse);
      expect(useSslCommerz, isFalse);
      expect(useWebview, isFalse);
      expect(useCashOnDelivery, isFalse);
      expect(defaultPaymentMethod, isEmpty);
    },
  );

  test('gateway credential constants are empty', () {
    expect(paypalClientId, isEmpty);
    expect(paypalClientSecret, isEmpty);
    expect(storeId, isEmpty);
    expect(storePassword, isEmpty);
    expect(razorpayid, isEmpty);
    expect(tapApiId, isEmpty);
    expect(paystackPublicId, isEmpty);
    expect(paystackSecretId, isEmpty);
    expect(flutterwavePublicKey, isEmpty);
    expect(flutterwaveSecretKey, isEmpty);
    expect(flutterwaveEncryptionKey, isEmpty);
    expect(stripePublishableKey, isEmpty);
    expect(stripeSecretKey, isEmpty);
  });
}
