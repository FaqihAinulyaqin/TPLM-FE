class Comment {
  final int id;
  final int announcementId;
  final int userId;
  final String authorName;
  final String content;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Comment({
    required this.id,
    required this.announcementId,
    required this.userId,
    required this.authorName,
    required this.content,
    required this.createdAt,
    this.updatedAt,
  });

  factory Comment.fromJson(Map<String, dynamic> json) {
    // Handle user object or user name string
    String userName = 'Unknown';
    if (json['user'] is Map) {
      userName = json['user']['name'] ?? 'Unknown';
    } else if (json['author_name'] is String) {
      userName = json['author_name'];
    }

    // Safe type casting for numeric fields
    int parseIntField(dynamic value) {
      if (value is int) return value;
      if (value is String) return int.tryParse(value) ?? 0;
      return 0;
    }

    return Comment(
      id: parseIntField(json['id']),
      announcementId: parseIntField(json['announcement_id']),
      userId: parseIntField(json['user_id']),
      authorName: userName,
      content: json['comment'] ?? json['content'] ?? '',
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
    );
  }
}
