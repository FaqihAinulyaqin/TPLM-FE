import '../models/user.dart';

class AuthAPIMock {
  static Future<Map<String, dynamic>> login(
    String username,
    String password,
  ) async {
    // Simulasi delay network
    await Future.delayed(const Duration(seconds: 2));

    // Return dummy user berdasarkan username
    if (username.contains('guru')) {
      final user = User(
        id: 1,
        name: 'Ibu Siti (Guru)',
        email: 'guru@example.com',
        role: 'teacher',
      );
      return {'user': user, 'token': 'mock_token_guru'};
    } else {
      final user = User(
        id: 2,
        name: 'Andi (Murid)',
        email: 'murid@example.com',
        role: 'student',
      );
      return {'user': user, 'token': 'mock_token_murid'};
    }
  }

  static Future<void> logout() async {
    await Future.delayed(const Duration(seconds: 1));
  }
}
