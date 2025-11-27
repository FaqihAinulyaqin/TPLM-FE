import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../models/comment.dart';

class CommentAPI {
  static final Dio _dio = Dio();
  static final String _baseUrl = '${dotenv.env['API_HOST']}';

  // User: Membuat komentar di postingan/pengumuman
  static Future<Comment> createComment(
    int classId,
    String targetType, // 'post' atau 'announcement'
    int targetId,
    String content,
  ) async {
    try {
      final response = await _dio.post(
        '$_baseUrl/classes/$classId/comments',
        data: {
          'target_type': targetType,
          'target_id': targetId,
          'content': content,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return Comment.fromJson(response.data['comment']);
      } else {
        throw Exception('Failed to create comment: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Create comment error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Mendapatkan daftar komentar di postingan
  static Future<List<Comment>> getPostComments(
    int classId,
    int topicId,
    int postId,
  ) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/classes/$classId/topics/$topicId/posts/$postId/comments',
      );

      if (response.statusCode == 200) {
        List<dynamic> comments = response.data['comments'];
        return comments.map((c) => Comment.fromJson(c)).toList();
      } else {
        throw Exception('Failed to fetch comments: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Fetch comments error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Mendapatkan daftar komentar di pengumuman
  static Future<List<Comment>> getAnnouncementComments(
    int classId,
    int announcementId,
  ) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/classes/$classId/announcements/$announcementId/comments',
      );

      if (response.statusCode == 200) {
        List<dynamic> comments = response.data['comments'];
        return comments.map((c) => Comment.fromJson(c)).toList();
      } else {
        throw Exception('Failed to fetch comments: ${response.statusCode}');
      }
    } on DioException catch (e) {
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
      final response = await _dio.put(
        '$_baseUrl/classes/$classId/comments/$commentId',
        data: {'content': content},
      );

      if (response.statusCode == 200) {
        return Comment.fromJson(response.data['comment']);
      } else {
        throw Exception('Failed to update comment: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Update comment error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // User: Menghapus komentar milik sendiri
  static Future<void> deleteComment(int classId, int commentId) async {
    try {
      final response = await _dio.delete(
        '$_baseUrl/classes/$classId/comments/$commentId',
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw Exception('Failed to delete comment: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Delete comment error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}
