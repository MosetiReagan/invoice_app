# SalesPro Mobile POS

Flutter source for the SalesPro point-of-sale mobile application. The app entry
point is `lib/main.dart`; native Android and iOS projects are in `android/` and
`ios/`. The navigation includes sales, products, purchases, customers, expenses,
stock, reports, delivery, payments and account screens.

The app initializes Firebase Core, Authentication, Realtime Database and
Storage. Before running it, configure those services for a Firebase project you
control and review that project's Authentication settings and database/storage
security rules. Client Firebase configuration is not an access-control boundary.

## Requirements and local development

Use a Flutter SDK whose Dart version satisfies the range in `pubspec.yaml`
(`>=2.12.0 <3.0.0`). The current declaration does not include Dart 3. Android
and iOS builds also require their platform toolchains and the native setup for
the bundled Flutter plugins.

```sh
flutter pub get
flutter analyze
flutter test
flutter run
```

The checked-in widget test is still the generated counter example and does not
cover SalesPro screens. Android release configuration currently uses the debug
signing key; set up a private release key before producing a distributable
Android build. Do not commit signing keys or local Firebase credentials.

## Project status

This repository has no production release qualification or device test results.
The dependency set and native build files date from the original 2023 project;
verify plugin and store requirements before preparing a release. There is no
license file in this repository, so reuse rights have not been specified here.
