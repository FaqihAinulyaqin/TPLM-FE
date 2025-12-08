import 'package:dio/dio.dart';

/// Utility class untuk handle berbagai format response dari API backend
class APIResponseHandler {
  /// Extract data dari response dengan fleksibilitas untuk berbagai format
  ///
  /// Backend bisa return:
  /// - { success, data: object/array }
  /// - { success, data: { user: object } }
  /// - { success, user: object }
  /// - { success, classes: array }
  static dynamic extractData(Response response, {String? key}) {
    if (response.data is! Map) {
      return response.data;
    }

    final Map<String, dynamic> data = response.data as Map<String, dynamic>;

    // Jika ada 'data' field, prioritaskan itu
    if (data.containsKey('data')) {
      return data['data'];
    }

    // Jika key spesifik diberikan, gunakan itu
    if (key != null && data.containsKey(key)) {
      return data[key];
    }

    // Fallback: return keseluruhan response
    return data;
  }

  /// Extract nested data dengan path tertentu
  /// Contoh: extractNested(response, 'data.user') akan return response['data']['user']
  static dynamic extractNested(Response response, String path) {
    final parts = path.split('.');
    dynamic current = response.data is Map ? response.data : response.data;

    for (final part in parts) {
      if (current is Map && current.containsKey(part)) {
        current = current[part];
      } else {
        return null;
      }
    }

    return current;
  }

  /// Check apakah response dianggap success
  static bool isSuccess(Response response) {
    if (response.data is Map) {
      final Map<String, dynamic> data = response.data as Map<String, dynamic>;
      if (data.containsKey('success')) {
        return data['success'] == true;
      }
    }

    // Jika tidak ada field 'success', anggap success berdasarkan status code
    return response.statusCode != null &&
        response.statusCode! >= 200 &&
        response.statusCode! < 300;
  }

  /// Get error message dari response
  static String? getErrorMessage(Response? response) {
    if (response == null) return null;

    if (response.data is Map) {
      final Map<String, dynamic> data = response.data as Map<String, dynamic>;
      if (data.containsKey('message')) {
        return data['message'] as String?;
      }
    }

    return null;
  }
}
