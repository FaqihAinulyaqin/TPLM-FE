import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../models/class_member.dart';
import '../utils/dio_client.dart';

class ClassMemberAPI {
  static final String _baseUrl = '${dotenv.env['API_HOST']}';
  static final DioClient _dioClient = DioClient();

  // Mendapatkan daftar anggota kelas
  static Future<List<ClassMember>> getClassMembers(int classId) async {
    try {
      final response = await _dioClient.dio.get('$_baseUrl/classes/$classId');

      if (response.statusCode == 200) {
        // Backend returns: { success: true, data: { students: [...] } }
        final data = response.data['data'] as Map<String, dynamic>;
        List<dynamic> members = data['students'] ?? [];
        return members
            .map((m) => ClassMember.fromJson(m as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Failed to fetch members: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Fetch members error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Mendapatkan daftar guru di kelas
  static Future<List<ClassMember>> getTeachers(int classId) async {
    try {
      final response = await _dioClient.dio.get('$_baseUrl/classes/$classId');

      if (response.statusCode == 200) {
        // Backend returns: { success: true, data: { teacher: {...} } }
        final data = response.data['data'] as Map<String, dynamic>;
        final teacher = data['teacher'] as Map<String, dynamic>;
        return [ClassMember.fromJson(teacher)];
      } else {
        throw Exception('Failed to fetch teachers: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Fetch teachers error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Mendapatkan daftar murid di kelas
  static Future<List<ClassMember>> getStudents(int classId) async {
    try {
      final response = await _dioClient.dio.get('$_baseUrl/classes/$classId');

      if (response.statusCode == 200) {
        // Backend returns: { success: true, data: { students: [...] } }
        final data = response.data['data'] as Map<String, dynamic>;
        List<dynamic> students = data['students'] ?? [];
        return students
            .map((s) => ClassMember.fromJson(s as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Failed to fetch students: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Fetch students error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Guru: Menghapus anggota dari kelas
  static Future<void> removeMember(int classId, int memberId) async {
    try {
      final response = await _dioClient.dio.delete(
        '$_baseUrl/classes/$classId/members/$memberId',
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw Exception('Failed to remove member: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Remove member error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}
