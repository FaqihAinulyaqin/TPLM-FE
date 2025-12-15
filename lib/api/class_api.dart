import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../models/class.dart';
import '../utils/dio_client.dart';

class ClassAPI {
  static final String _baseUrl = '${dotenv.env['API_HOST']}';
  static final DioClient _dioClient = DioClient();

  // Guru: Membuat kelas baru
  static Future<ClassRoom> createClass({
    required String name,
    required String description,
    required String subject,
  }) async {
    try {
      final response = await _dioClient.dio.post(
        '$_baseUrl/classes',
        data: {'name': name, 'description': description, 'subject': subject},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Backend returns: { success: true, data: classRoom }
        final classData = response.data['data'] as Map<String, dynamic>;
        return ClassRoom.fromJson(classData);
      } else {
        throw Exception('Failed to create class: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Create class error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Murid: Bergabung ke kelas dengan kode
  static Future<ClassRoom> joinClass(String classCode) async {
    try {
      final response = await _dioClient.dio.post(
        '$_baseUrl/classes/join',
        data: {'class_code': classCode},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Backend returns: { success: true, data: classRoom }
        final classData = response.data['data'] as Map<String, dynamic>;
        return ClassRoom.fromJson(classData);
      } else {
        throw Exception('Failed to join class: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Join class error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Mendapatkan daftar kelas user
  static Future<List<ClassRoom>> getMyClasses() async {
    try {
      final response = await _dioClient.dio.get('$_baseUrl/classes');

      if (response.statusCode == 200) {
        // Backend returns: { success: true, data: [...] }
        final data = response.data['data'] as List<dynamic>;
        return data
            .map((c) => ClassRoom.fromJson(c as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Failed to fetch classes: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Fetch classes error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Mendapatkan detail kelas
  static Future<ClassRoom> getClassDetail(int classId) async {
    try {
      final response = await _dioClient.dio.get('$_baseUrl/classes/$classId');

      if (response.statusCode == 200) {
        // Backend returns: { success: true, data: { class: {...}, ... } }
        final classData =
            response.data['data']['class'] as Map<String, dynamic>;
        return ClassRoom.fromJson(classData);
      } else {
        throw Exception('Failed to fetch class detail: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Fetch class detail error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Guru: Menghapus kelas
  static Future<void> deleteClass(int classId) async {
    try {
      final response = await _dioClient.dio.delete(
        '$_baseUrl/classes/$classId',
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw Exception('Failed to delete class: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Delete class error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}
