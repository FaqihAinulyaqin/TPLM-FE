import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../models/comment.dart';
import '../utils/dio_client.dart';

class CommentAPI {
  static final DioClient _dioClient = DioClient();
  static final String _baseUrl = '${dotenv.env['API_HOST']}';

  // User: Membuat komentar di pengumuman
  static Future<Comment> addComment(
    int classId,
    int announcementId,
    String content,
  ) async {
    try {
      final response = await _dioClient.dio.post(
        '$_baseUrl/classes/$classId/announcements/$announcementId/comments',
        data: {'comment': content},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return Comment.fromJson(response.data['data']);
      } else {
        throw Exception('Failed to create comment: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null && e.response?.data is Map) {
        final errorData = e.response?.data as Map<String, dynamic>;
        final message =
            errorData['message'] ??
            errorData['error'] ??
            'Gagal menambah komentar';
        throw Exception(message);
      }
      throw Exception('Create comment error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Mendapatkan daftar komentar di pengumuman
  static Future<List<Comment>> getComments(
    int classId,
    int announcementId,
  ) async {
    try {
      final response = await _dioClient.dio.get(
        '$_baseUrl/classes/$classId/announcements/$announcementId/comments',
      );

      if (response.statusCode == 200) {
        List<dynamic> comments =
            response.data['data'] ?? response.data['comments'] ?? [];
        return comments.map((c) => Comment.fromJson(c)).toList();
      } else {
        throw Exception('Failed to fetch comments: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null && e.response?.data is Map) {
        final errorData = e.response?.data as Map<String, dynamic>;
        final message =
            errorData['message'] ??
            errorData['error'] ??
            'Gagal memuat komentar';
        throw Exception(message);
      }
      throw Exception('Fetch comments error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Mendapatkan daftar komentar di postingan (untuk future use)
  static Future<List<Comment>> getPostComments(
    int classId,
    int topicId,
    int postId,
  ) async {
    try {
      final response = await _dioClient.dio.get(
        '$_baseUrl/classes/$classId/topics/$topicId/posts/$postId/comments',
      );

      if (response.statusCode == 200) {
        List<dynamic> comments =
            response.data['data'] ?? response.data['comments'] ?? [];
        return comments.map((c) => Comment.fromJson(c)).toList();
      } else {
        throw Exception('Failed to fetch comments: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null && e.response?.data is Map) {
        final errorData = e.response?.data as Map<String, dynamic>;
        final message =
            errorData['message'] ??
            errorData['error'] ??
            'Gagal memuat komentar';
        throw Exception(message);
      }
      throw Exception('Fetch comments error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // User: Mengedit komentar milik sendiri
  static Future<Comment> updateComment(
    int classId,
    int commentId,
    String content,
  ) async {
    try {
      final response = await _dioClient.dio.put(
        '$_baseUrl/classes/$classId/comments/$commentId',
        data: {'comment': content},
      );

      if (response.statusCode == 200) {
        return Comment.fromJson(response.data['data']);
      } else {
        throw Exception('Failed to update comment: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null && e.response?.data is Map) {
        final errorData = e.response?.data as Map<String, dynamic>;
        final message =
            errorData['message'] ??
            errorData['error'] ??
            'Gagal mengubah komentar';
        throw Exception(message);
      }
      throw Exception('Update comment error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // User: Menghapus komentar milik sendiri
  static Future<void> deleteComment(int classId, int commentId) async {
    try {
      final response = await _dioClient.dio.delete(
        '$_baseUrl/classes/$classId/comments/$commentId',
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw Exception('Failed to delete comment: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null && e.response?.data is Map) {
        final errorData = e.response?.data as Map<String, dynamic>;
        final message =
            errorData['message'] ??
            errorData['error'] ??
            'Gagal menghapus komentar';
        throw Exception(message);
      }
      throw Exception('Delete comment error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}
