import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../models/user.dart';
import '../utils/dio_client.dart';

class AuthAPI {
  static final String _baseUrl = '${dotenv.env['API_HOST']}';
  static final DioClient _dioClient = DioClient();

  static Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    try {
      final response = await _dioClient.dio.post(
        '$_baseUrl/login',
        data: {'email': email, 'password': password},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Backend returns: { success: true, data: { user: {...}, token: "..." } }
        final data = response.data['data'] as Map<String, dynamic>;
        final user = User.fromJson(data['user']);
        final token = data['token'] as String;

        // Save token
        _dioClient.saveToken(token);

        return {'user': user, 'token': token};
      } else {
        throw Exception('Failed to login: ${response.statusCode}');
      }
    } on DioException catch (e) {
      // Handle validation errors (422) and auth errors (401)
      if (e.response != null) {
        final errorData = e.response!.data as Map<String, dynamic>?;
        final message = errorData?['message'] ?? 'Login gagal';
        final errors = errorData?['errors'] as Map<String, dynamic>?;

        // Build detailed error message
        String errorMessage = message;
        if (errors != null && errors.isNotEmpty) {
          final firstError = errors.values.first;
          if (firstError is List && firstError.isNotEmpty) {
            errorMessage = firstError[0];
          }
        }

        throw Exception(errorMessage);
      }
      throw Exception('Login error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  static Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
    String passwordConfirmation,
    String role,
  ) async {
    try {
      final response = await _dioClient.dio.post(
        '$_baseUrl/register',
        data: {
          'name': name,
          'email': email,
          'password': password,
          'password_confirmation': passwordConfirmation,
          'role': role,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Backend returns: { success: true, data: { user: {...}, token: "..." } }
        final data = response.data['data'] as Map<String, dynamic>;
        final user = User.fromJson(data['user']);
        final token = data['token'] as String;

        // Save token
        _dioClient.saveToken(token);

        return {'user': user, 'token': token};
      } else {
        throw Exception('Failed to register: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Register error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  static Future<void> logout() async {
    try {
      await _dioClient.dio.post('$_baseUrl/logout');
      _dioClient.clearToken();
    } on DioException catch (e) {
      throw Exception('Logout error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  static Future<User> getCurrentUser() async {
    try {
      final response = await _dioClient.dio.get('$_baseUrl/me');

      if (response.statusCode == 200) {
        return User.fromJson(response.data['data']);
      } else {
        throw Exception('Failed to get user: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Get user error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}
