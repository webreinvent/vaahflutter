import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:vaahflutter/vaahextendflutter/services/deep_links/deep_links.dart';

void main() {
  group('DeepLinks.createLink', () {
    test('round-trips path, data and auth through the payload query param', () {
      final String? link = DeepLinks.createLink(
        domain: 'app.example.com',
        path: 'profile',
        data: {'id': 7},
        auth: 'tok123',
      );

      expect(link, isNotNull);

      final Uri uri = Uri.parse(link!);
      expect(uri.scheme, 'https');
      expect(uri.host, 'app.example.com');
      expect(uri.path, '/deep-link');

      final Map<String, dynamic> payload =
          jsonDecode(uri.queryParameters['payload']!) as Map<String, dynamic>;
      expect(payload['path'], 'profile');
      expect(payload['data'], {'id': 7});
      expect(payload['auth'], 'tok123');
    });

    test('returns a link with null payload fields when only domain is given', () {
      final String? link = DeepLinks.createLink(domain: 'app.example.com');

      expect(link, isNotNull);

      final Uri uri = Uri.parse(link!);
      final Map<String, dynamic> payload =
          jsonDecode(uri.queryParameters['payload']!) as Map<String, dynamic>;
      expect(payload['path'], isNull);
      expect(payload['data'], isNull);
      expect(payload['auth'], isNull);
    });
  });
}
