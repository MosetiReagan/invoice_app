import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_pos/Screens/language/language_provider.dart';

void main() {
  test('language changes update the locale and notify listening screens', () {
    final provider = LanguageChangeProvider();
    addTearDown(provider.dispose);
    var notifications = 0;
    provider.addListener(() => notifications++);

    expect(provider.currentLocale.languageCode, 'en');

    provider.changeLocale('fr');

    expect(provider.currentLocale.languageCode, 'fr');
    expect(notifications, 1);
  });
}
