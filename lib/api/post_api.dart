import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../models/post.dart';

class PostAPI {
  static final Dio _dio = Dio();
  static final String _baseUrl = '${dotenv.env['API_HOST']}';

  // Guru: Membuat postingan di topik
  static Future<Post> createPost(
    int classId,
    int topicId,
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
        '$_baseUrl/classes/$classId/topics/$topicId/posts',
        data: formData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return Post.fromJson(response.data['post']);
      } else {
        throw Exception('Failed to create post: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Create post error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Mendapatkan daftar postingan di topik
  static Future<List<Post>> getPosts(int classId, int topicId) async {
    try {
      final response = await _dio.get('$_baseUrl/classes/$classId/topics/$topicId/posts');

      if (response.statusCode == 200) {
        List<dynamic> posts = response.data['posts'];
        return posts.map((p) => Post.fromJson(p)).toList();
      } else {
        throw Exception('Failed to fetch posts: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Fetch posts error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Mendapatkan detail postingan
  static Future<Post> getPostDetail(int classId, int topicId, int postId) async {
    try {
      final response = await _dio.get('$_baseUrl/classes/$classId/topics/$topicId/posts/$postId');

      if (response.statusCode == 200) {
        return Post.fromJson(response.data['post']);
      } else {
        throw Exception('Failed to fetch post: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Fetch post error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Guru: Mengedit postingan
  static Future<Post> updatePost(
    int classId,
    int topicId,
    int postId,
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
        '$_baseUrl/classes/$classId/topics/$topicId/posts/$postId',
        data: formData,
      );

      if (response.statusCode == 200) {
        return Post.fromJson(response.data['post']);
      } else {
        throw Exception('Failed to update post: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Update post error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Guru: Menghapus postingan
  static Future<void> deletePost(int classId, int topicId, int postId) async {
    try {
      final response = await _dio.delete('$_baseUrl/classes/$classId/topics/$topicId/posts/$postId');

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw Exception('Failed to delete post: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Delete post error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}
