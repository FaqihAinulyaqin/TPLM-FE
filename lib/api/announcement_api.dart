import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../models/announcement.dart';
import '../utils/dio_client.dart';

class AnnouncementAPI {
  static final String _baseUrl = '${dotenv.env['API_HOST']}';
  static final DioClient _dioClient = DioClient();

  // Guru: Membuat pengumuman/materi/tugas
  static Future<Announcement> createAnnouncement(
    int classId, {
    required String type,
    required String title,
    String? description,
    int? topicId,
    bool allowComments = true,
    List<String>? attachments,
  }) async {
    try {
      FormData formData = FormData.fromMap({
        'type': type,
        'title': title,
        'description': description,
        'allow_comments': allowComments ? '1' : '0',
        if (topicId != null) 'topic_id': topicId,
      });

      if (attachments != null && attachments.isNotEmpty) {
        for (String attachment in attachments) {
          formData.files.add(
            MapEntry('attachments[]', await MultipartFile.fromFile(attachment)),
          );
        }
      }

      final response = await _dioClient.dio.post(
        '$_baseUrl/classes/$classId/announcements',
        data: formData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Backend returns: { success: true, data: {...} }
        final announcementData = response.data['data'] as Map<String, dynamic>;
        return Announcement.fromJson(announcementData);
      } else {
        throw Exception(
          'Failed to create announcement: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      // Handle validation errors (422) and other errors
      if (e.response != null) {
        final errorData = e.response!.data as Map<String, dynamic>?;
        final message =
            errorData?['message'] ?? 'Failed to create announcement';
        final errors = errorData?['errors'] as Map<String, dynamic>?;

        // Build detailed error message
        String errorMessage = message;
        if (errors != null && errors.isNotEmpty) {
          final errorMessages = <String>[];
          errors.forEach((key, value) {
            if (value is List && value.isNotEmpty) {
              errorMessages.add(value[0]);
            }
          });
          if (errorMessages.isNotEmpty) {
            errorMessage = errorMessages.join('\n');
          }
        }

        throw Exception(errorMessage);
      }
      throw Exception('Create announcement error: ${e.message}');
    } catch (e) {
      throw Exception('$e');
    }
  }

  // Mendapatkan daftar pengumuman/tugas di kelas
  static Future<List<Announcement>> getAnnouncements(int classId) async {
    try {
      final response = await _dioClient.dio.get(
        '$_baseUrl/classes/$classId/announcements',
      );

      if (response.statusCode == 200) {
        // Backend returns: { success: true, data: [...] }
        List<dynamic> announcements = response.data['data'] ?? [];
        return announcements
            .map((a) => Announcement.fromJson(a as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(
          'Failed to fetch announcements: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      throw Exception('Fetch announcements error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Mendapatkan detail pengumuman
  static Future<Announcement> getAnnouncementDetail(
    int classId,
    int announcementId,
  ) async {
    try {
      final response = await _dioClient.dio.get(
        '$_baseUrl/classes/$classId/announcements/$announcementId',
      );

      if (response.statusCode == 200) {
        // Backend returns: { success: true, data: {...} }
        return Announcement.fromJson(
          response.data['data'] as Map<String, dynamic>,
        );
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
    int announcementId, {
    required String title,
    String? description,
    bool allowComments = false,
    List<String>? attachments,
  }) async {
    try {
      FormData formData = FormData.fromMap({
        'title': title,
        'description': description,
        'allow_comments': allowComments,
      });

      if (attachments != null && attachments.isNotEmpty) {
        for (String attachment in attachments) {
          formData.files.add(
            MapEntry('attachments[]', await MultipartFile.fromFile(attachment)),
          );
        }
      }

      final response = await _dioClient.dio.put(
        '$_baseUrl/classes/$classId/announcements/$announcementId',
        data: formData,
      );

      if (response.statusCode == 200) {
        // Backend returns: { success: true, data: {...} }
        return Announcement.fromJson(
          response.data['data'] as Map<String, dynamic>,
        );
      } else {
        throw Exception(
          'Failed to update announcement: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      throw Exception('Update announcement error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Guru: Menghapus pengumuman
  static Future<void> deleteAnnouncement(
    int classId,
    int announcementId,
  ) async {
    try {
      final response = await _dioClient.dio.delete(
        '$_baseUrl/classes/$classId/announcements/$announcementId',
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw Exception(
          'Failed to delete announcement: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      throw Exception('Delete announcement error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}
