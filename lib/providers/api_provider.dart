import '../api/auth.dart';
import '../api/class_api.dart';
import '../models/class.dart';

// ✅ PRODUCTION MODE - Real API enabled
bool useMockAPI = false;

class APIProvider {
  static Future<Map<String, dynamic>> login(
    String username,
    String password,
  ) async {
    if (useMockAPI) {
      throw Exception('Mock mode is disabled. Please use real backend.');
    }
    return AuthAPI.login(username, password);
  }

  static Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
    String passwordConfirmation,
    String role,
  ) async {
    if (useMockAPI) {
      throw Exception('Mock mode is disabled. Please use real backend.');
    }
    return AuthAPI.register(name, email, password, passwordConfirmation, role);
  }

  static Future<void> logout() async {
    if (useMockAPI) {
      throw Exception('Mock mode is disabled. Please use real backend.');
    }
    return AuthAPI.logout();
  }

  static Future<List<ClassRoom>> getMyClasses() async {
    if (useMockAPI) {
      throw Exception('Mock mode is disabled. Please use real backend.');
    }
    return ClassAPI.getMyClasses();
  }

  // Fungsi untuk toggle mode (hanya untuk testing)
  static void toggleMockAPI(bool isMock) {
    useMockAPI = isMock;
  }

  // Fungsi untuk cek current mode
  static bool isMockMode() {
    return useMockAPI;
  }
}
