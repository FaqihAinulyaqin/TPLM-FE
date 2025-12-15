import 'attachment.dart';

class Announcement {
  final int id;
  final int classId;
  final int? topicId;
  final int teacherId;
  final String author; // nama teacher dari relation
  final String type; // material, assignment, quiz, question
  final String title;
  final String? description;
  final bool allowComments;
  final bool isReused;
  final List<Attachment> attachments;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Announcement({
    required this.id,
    required this.classId,
    this.topicId,
    required this.teacherId,
    required this.author,
    required this.type,
    required this.title,
    this.description,
    required this.allowComments,
    required this.isReused,
    required this.attachments,
    required this.createdAt,
    this.updatedAt,
  });

  factory Announcement.fromJson(Map<String, dynamic> json) {
    // Handle both direct teacher name and teacher object
    String authorName = 'Unknown';
    if (json['teacher'] is String) {
      authorName = json['teacher'];
    } else if (json['teacher'] is Map) {
      authorName = json['teacher']['name'] ?? 'Unknown';
    } else if (json['author'] is String) {
      authorName = json['author'];
    }

    // Parse attachments
    List<Attachment> attachments = [];
    if (json['attachments'] is List) {
      attachments = (json['attachments'] as List)
          .map((a) => Attachment.fromJson(a))
          .toList();
    }

    // Safe int parsing
    int parseIntField(dynamic value) {
      if (value is int) return value;
      if (value is String) {
        return int.tryParse(value) ?? 0;
      }
      return 0;
    }

    // Safe bool parsing
    bool parseBoolField(dynamic value) {
      if (value is bool) return value;
      if (value is int) return value != 0;
      if (value is String) return value == '1' || value.toLowerCase() == 'true';
      return false;
    }

    return Announcement(
      id: parseIntField(json['id']),
      classId: parseIntField(json['class_id']),
      topicId: json['topic_id'] != null
          ? parseIntField(json['topic_id'])
          : null,
      teacherId: parseIntField(json['teacher_id']),
      author: authorName,
      type: json['type'] ?? 'material',
      title: json['title'],
      description: json['description'],
      allowComments: parseBoolField(json['allow_comments']),
      isReused: parseBoolField(json['is_reused']),
      attachments: attachments,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
    );
  }
}
