import '../models/user.dart';

class AuthAPIMock {
  static Future<User> login(String username, String password) async {
    // Simulasi delay network
    await Future.delayed(const Duration(seconds: 2));

    // Return dummy user berdasarkan username
    if (username.contains('guru')) {
      return User(
        id: 1,
        name: 'Ibu Siti (Guru)',
        username: username,
        role: 'guru',
      );
    } else {
      return User(
        id: 2,
        name: 'Andi (Murid)',
        username: username,
        role: 'murid',
      );
    }
  }

  static Future<void> logout() async {
    await Future.delayed(const Duration(seconds: 1));
  }
}
