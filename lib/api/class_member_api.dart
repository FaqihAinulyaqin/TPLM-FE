import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../models/class_member.dart';

class ClassMemberAPI {
  static final Dio _dio = Dio();
  static final String _baseUrl = '${dotenv.env['API_HOST']}';

  // Mendapatkan daftar anggota kelas
  static Future<List<ClassMember>> getClassMembers(int classId) async {
    try {
      final response = await _dio.get('$_baseUrl/classes/$classId/members');

      if (response.statusCode == 200) {
        List<dynamic> members = response.data['members'];
        return members.map((m) => ClassMember.fromJson(m)).toList();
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
      final response = await _dio.get('$_baseUrl/classes/$classId/teachers');

      if (response.statusCode == 200) {
        List<dynamic> teachers = response.data['teachers'];
        return teachers.map((t) => ClassMember.fromJson(t)).toList();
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
      final response = await _dio.get('$_baseUrl/classes/$classId/students');

      if (response.statusCode == 200) {
        List<dynamic> students = response.data['students'];
        return students.map((s) => ClassMember.fromJson(s)).toList();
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
      final response = await _dio.delete('$_baseUrl/classes/$classId/members/$memberId');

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
