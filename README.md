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

Use Flutter 3.13 or newer with Dart 3.1 or newer, within the SDK ranges in
`pubspec.yaml`. These lower bounds match the checked-in dependency lockfile.
Android and iOS builds also require their platform toolchains and the native
setup for the bundled Flutter plugins.

```sh
flutter pub get
flutter analyze
flutter test
flutter run
```

The unit tests cover product record serialization and language-provider
notifications. They do not cover SalesPro screens or live Firebase operations. Android release configuration currently uses the debug
signing key; set up a private release key before producing a distributable
Android build. Do not commit signing keys or local Firebase credentials.

## Project status

This repository has no production release qualification or device test results.
The dependency set and native build files date from the original 2023 project;
verify plugin and store requirements before preparing a release. There is no
license file in this repository, so reuse rights have not been specified here.

## Payment security

The historical source contained gateway credential values. They have been
removed from the current source, but previous Git revisions still contain
them. Owners must revoke or rotate any real affected credentials with the
payment providers; removing source values is not a credential rotation.

The legacy online-payment flow is disabled. It passed gateway secrets to the
mobile client and used client callbacks to grant subscriptions. Do not restore
that flow or put private gateway secrets in this app, build-time defines or
Firebase client-readable records. Implement authenticated server-side checkout
and verify signed provider notifications on the server before granting access.
Firebase rules must enforce access and subscription authorization independently
of any mobile UI checks. No server payment service or rule qualification is
included in this repository.
