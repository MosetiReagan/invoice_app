// Legacy online payment integrations are disabled until a backend verifies
// payment results and grants subscriptions. Never embed gateway secrets in a
// distributed mobile application or replace the empty constants with secrets.
const bool onlinePaymentsEnabled = false;

const bool usePaypal = false;
const bool usePaystack = false;
const bool usePaytm = false;
const bool useRazorpay = false;
const bool useFlutterwave = false;
const bool useStripe = false;
const bool useTap = false;
const bool useSslCommerz = false;
const bool useWebview = false;
const bool useCashOnDelivery = false;
const String defaultPaymentMethod = "";

//Paypal Settings
const String paypalClientId = '';
const String paypalClientSecret = '';
const bool sandbox = true;
const String paypalCurrency = 'USD';

//SSLCommerz Settings
const String storeId = '';
const String storePassword = '';
const bool sslSandbox = true;
// const String paypalCurrency = 'USD';

//Razorpay Settings
const String razorpayid = '';
const String razorpayCurrency = 'USD';

//Tap Payment Settings
const String tapApiId = '';

//Paystack Settings
const String paystackPublicId = '';
const String paystackSecretId = '';
const String payStackCurrency = 'ZAR';

//Flutterwave Settings
const String flutterwavePublicKey = '';
const String flutterwaveSecretKey = '';
const String flutterwaveEncryptionKey = '';
const String flutterwaveCurrency = 'ZAR';

//Stripe Settings
const String stripePublishableKey = '';
const String stripeSecretKey = '';
const String stripeCurrency = 'USD';
