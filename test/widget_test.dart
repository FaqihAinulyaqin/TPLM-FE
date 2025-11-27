// Unit tests for the LMS application models and providers.

import 'package:flutter_test/flutter_test.dart';
import 'package:lms_sdn_227_margut/models/user.dart';
import 'package:lms_sdn_227_margut/providers/api_provider.dart';

void main() {
  group('User Model Tests', () {
    test('User model can be created with required fields', () {
      final user = User(
        id: 1,
        name: 'Test User',
        username: 'testuser',
        role: 'guru',
      );

      expect(user.id, 1);
      expect(user.name, 'Test User');
      expect(user.username, 'testuser');
      expect(user.role, 'guru');
    });

    test('User model can be created from JSON', () {
      final json = {
        'id': 2,
        'name': 'Andi',
        'username': 'andi',
        'role': 'murid',
      };

      final user = User.fromJson(json);

      expect(user.id, 2);
      expect(user.name, 'Andi');
      expect(user.username, 'andi');
      expect(user.role, 'murid');
    });
  });

  group('API Provider Tests', () {
    test('API Provider mock mode is enabled by default', () {
      expect(APIProvider.isMockMode(), true);
    });

    test('API Provider can toggle mock mode', () {
      final initialMode = APIProvider.isMockMode();
      APIProvider.toggleMockAPI(!initialMode);
      expect(APIProvider.isMockMode(), !initialMode);
      // Reset
      APIProvider.toggleMockAPI(initialMode);
    });

    test('Mock login returns user with guru role for guru username', () async {
      APIProvider.toggleMockAPI(true);
      final user = await APIProvider.login('guru', 'password123');

      expect(user.role, 'guru');
      expect(user.username, 'guru');
    });

    test(
      'Mock login returns user with murid role for murid username',
      () async {
        APIProvider.toggleMockAPI(true);
        final user = await APIProvider.login('murid', 'password123');

        expect(user.role, 'murid');
        expect(user.username, 'murid');
      },
    );
  });
}
