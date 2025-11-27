import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../models/announcement.dart';

class AnnouncementAPI {
  static final Dio _dio = Dio();
  static final String _baseUrl = '${dotenv.env['API_HOST']}';

  // Guru: Membuat pengumuman
  static Future<Announcement> createAnnouncement(
    int classId,
    String content, {
    String? attachment,
    bool allowComments = false,
  }) async {
    try {
      FormData formData = FormData.fromMap({
        'content': content,
        'allow_comments': allowComments,
      });

      if (attachment != null) {
        formData.files.add(
          MapEntry(
            'attachment',
            await MultipartFile.fromFile(attachment),
          ),
        );
      }

      final response = await _dio.post(
        '$_baseUrl/classes/$classId/announcements',
        data: formData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return Announcement.fromJson(response.data['announcement']);
      } else {
        throw Exception('Failed to create announcement: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Create announcement error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Mendapatkan daftar pengumuman di kelas
  static Future<List<Announcement>> getAnnouncements(int classId) async {
    try {
      final response = await _dio.get('$_baseUrl/classes/$classId/announcements');

      if (response.statusCode == 200) {
        List<dynamic> announcements = response.data['announcements'];
        return announcements.map((a) => Announcement.fromJson(a)).toList();
      } else {
        throw Exception('Failed to fetch announcements: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Fetch announcements error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Mendapatkan detail pengumuman
  static Future<Announcement> getAnnouncementDetail(int classId, int announcementId) async {
    try {
      final response = await _dio.get('$_baseUrl/classes/$classId/announcements/$announcementId');

      if (response.statusCode == 200) {
        return Announcement.fromJson(response.data['announcement']);
      } else {
        throw Exception('Failed to fetch announcement: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Fetch announcement error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Guru: Mengedit pengumuman
  static Future<Announcement> updateAnnouncement(
    int classId,
    int announcementId,
    String content, {
    String? attachment,
    bool allowComments = false,
  }) async {
    try {
      FormData formData = FormData.fromMap({
        'content': content,
        'allow_comments': allowComments,
      });

      if (attachment != null) {
        formData.files.add(
          MapEntry(
            'attachment',
            await MultipartFile.fromFile(attachment),
          ),
        );
      }

      final response = await _dio.put(
        '$_baseUrl/classes/$classId/announcements/$announcementId',
        data: formData,
      );

      if (response.statusCode == 200) {
        return Announcement.fromJson(response.data['announcement']);
      } else {
        throw Exception('Failed to update announcement: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Update announcement error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Guru: Menghapus pengumuman
  static Future<void> deleteAnnouncement(int classId, int announcementId) async {
    try {
      final response = await _dio.delete('$_baseUrl/classes/$classId/announcements/$announcementId');

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw Exception('Failed to delete announcement: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Delete announcement error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}
