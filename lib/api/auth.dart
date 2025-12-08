import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../models/user.dart';
import '../utils/api_response_handler.dart';

class AuthAPI {
  static final Dio _dio = Dio();
  static final String _baseUrl = '${dotenv.env['API_HOST']}';

  static Future<User> login(String username, String password) async {
    try {
      final response = await _dio.post(
        '$_baseUrl/auth/login',
        data: {'username': username, 'password': password},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Try multiple response formats
        dynamic userData = APIResponseHandler.extractData(
          response,
          key: 'user',
        );

        // If data is nested under 'data', try extracting user from there
        if (userData is Map && userData.containsKey('user')) {
          userData = userData['user'];
        }

        return User.fromJson(userData);
      } else {
        throw Exception('Failed to login: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Login error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  static Future<void> logout() async {
    try {
      await _dio.post('$_baseUrl/auth/logout');
    } on DioException catch (e) {
      throw Exception('Logout error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}
