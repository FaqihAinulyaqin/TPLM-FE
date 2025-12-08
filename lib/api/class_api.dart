import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../models/class.dart';
import '../utils/api_response_handler.dart';

class ClassAPI {
  static final Dio _dio = Dio();
  static final String _baseUrl = '${dotenv.env['API_HOST']}';

  // Guru: Membuat kelas baru
  static Future<ClassRoom> createClass(
    String name,
    String code,
    int teacherId,
  ) async {
    try {
      final response = await _dio.post(
        '$_baseUrl/classes',
        data: {'name': name, 'code': code, 'teacher_id': teacherId},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Handle both { data: object } and { class: object }
        dynamic classData = APIResponseHandler.extractData(
          response,
          key: 'class',
        );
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
  static Future<ClassRoom> joinClass(String code, int userId) async {
    try {
      final response = await _dio.post(
        '$_baseUrl/classes/join',
        data: {'code': code, 'user_id': userId},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Handle both { data: object } and { class: object }
        dynamic classData = APIResponseHandler.extractData(
          response,
          key: 'class',
        );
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
      final response = await _dio.get('$_baseUrl/classes');

      if (response.statusCode == 200) {
        // Handle both { data: array } and { classes: array }
        dynamic classesData = APIResponseHandler.extractData(
          response,
          key: 'classes',
        );
        if (classesData == null) {
          return [];
        }
        List<dynamic> classes = classesData is List
            ? classesData
            : [classesData];
        return classes.map((c) => ClassRoom.fromJson(c)).toList();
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
      final response = await _dio.get('$_baseUrl/classes/$classId');

      if (response.statusCode == 200) {
        // Handle both { data: object } and { class: object }
        dynamic classData = APIResponseHandler.extractData(
          response,
          key: 'class',
        );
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
      final response = await _dio.delete('$_baseUrl/classes/$classId');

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
