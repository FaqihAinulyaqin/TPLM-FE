import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../models/topic.dart';
import '../utils/api_response_handler.dart';

class TopicAPI {
  static final Dio _dio = Dio();
  static final String _baseUrl = '${dotenv.env['API_HOST']}';

  // Guru: Membuat topik baru
  static Future<Topic> createTopic(
    int classId,
    String type, // 'tugas', 'quiz', 'materi'
    String title,
  ) async {
    try {
      final response = await _dio.post(
        '$_baseUrl/classes/$classId/topics',
        data: {'type': type, 'title': title},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        dynamic topicData = APIResponseHandler.extractData(
          response,
          key: 'topic',
        );
        return Topic.fromJson(topicData);
      } else {
        throw Exception('Failed to create topic: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Create topic error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Mendapatkan daftar topik di kelas
  static Future<List<Topic>> getTopics(int classId) async {
    try {
      final response = await _dio.get('$_baseUrl/classes/$classId/topics');

      if (response.statusCode == 200) {
        List<dynamic> topics = response.data['topics'];
        return topics.map((t) => Topic.fromJson(t)).toList();
      } else {
        throw Exception('Failed to fetch topics: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Fetch topics error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Mendapatkan topik berdasarkan type
  static Future<List<Topic>> getTopicsByType(int classId, String type) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/classes/$classId/topics',
        queryParameters: {'type': type},
      );

      if (response.statusCode == 200) {
        List<dynamic> topics = response.data['topics'];
        return topics.map((t) => Topic.fromJson(t)).toList();
      } else {
        throw Exception('Failed to fetch topics: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Fetch topics error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Mendapatkan detail topik
  static Future<Topic> getTopicDetail(int classId, int topicId) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/classes/$classId/topics/$topicId',
      );

      if (response.statusCode == 200) {
        return Topic.fromJson(response.data['topic']);
      } else {
        throw Exception('Failed to fetch topic: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Fetch topic error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  // Guru: Menghapus topik
  static Future<void> deleteTopic(int classId, int topicId) async {
    try {
      final response = await _dio.delete(
        '$_baseUrl/classes/$classId/topics/$topicId',
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw Exception('Failed to delete topic: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Delete topic error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}
