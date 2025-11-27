import '../api/auth.dart';
import '../api/auth_mock.dart';
import '../models/user.dart';

// Toggle ini untuk switch antara mock dan real API
bool useMockAPI = true;

class APIProvider {
  static Future<User> login(String username, String password) {
    return useMockAPI
        ? AuthAPIMock.login(username, password)
        : AuthAPI.login(username, password);
  }

  static Future<void> logout() {
    return useMockAPI ? AuthAPIMock.logout() : AuthAPI.logout();
  }

  // Fungsi untuk toggle mode
  static void toggleMockAPI(bool isMock) {
    useMockAPI = isMock;
  }

  // Fungsi untuk cek current mode
  static bool isMockMode() {
    return useMockAPI;
  }
}
