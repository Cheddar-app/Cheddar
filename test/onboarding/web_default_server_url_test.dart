import 'package:flutter_test/flutter_test.dart';
import 'package:kuchie/src/features/settings/data/server_connection/web_default_server_url.dart';

void main() {
  group('isHostedAppUrl', () {
    const hosted = 'https://cheddar-app.github.io/Cheddar/';

    test('recognises the hosted app base path', () {
      expect(
        isHostedAppUrl('https://cheddar-app.github.io/Cheddar', hosted),
        isTrue,
      );
      expect(
        isHostedAppUrl(' https://cheddar-app.github.io/Cheddar/ ', hosted),
        isTrue,
      );
    });

    test('does not reject a different server', () {
      expect(isHostedAppUrl('https://reader.example.com', hosted), isFalse);
      expect(isHostedAppUrl('http://192.168.1.20:4567', hosted), isFalse);
    });

    test('does not treat empty values as a hosted app URL', () {
      expect(isHostedAppUrl(null, hosted), isFalse);
      expect(isHostedAppUrl('', hosted), isFalse);
      expect(isHostedAppUrl(hosted, ''), isFalse);
    });
  });
}
