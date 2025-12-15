// Unit tests for the LMS application models and providers.

import 'package:flutter_test/flutter_test.dart';
import 'package:lms_sdn_227_margut/models/user.dart';

void main() {
  group('User Model Tests', () {
    test('User model can be created with required fields', () {
      final user = User(
        id: 1,
        name: 'Test User',
        email: 'testuser@example.com',
        role: 'teacher',
      );

      expect(user.id, 1);
      expect(user.name, 'Test User');
      expect(user.email, 'testuser@example.com');
      expect(user.role, 'teacher');
    });

    test('User model can be created from JSON', () {
      final json = {
        'id': 2,
        'name': 'Andi',
        'email': 'andi@example.com',
        'role': 'student',
      };

      final user = User.fromJson(json);

      expect(user.id, 2);
      expect(user.name, 'Andi');
      expect(user.email, 'andi@example.com');
      expect(user.role, 'student');
    });
  });
}
