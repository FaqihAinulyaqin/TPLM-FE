class Announcement {
  final int id;
  final int classId;
  final int authorId;
  final String author;
  final String content;
  final String? attachment; // untuk lampiran
  final bool allowComments;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Announcement({
    required this.id,
    required this.classId,
    required this.authorId,
    required this.author,
    required this.content,
    this.attachment,
    required this.allowComments,
    required this.createdAt,
    this.updatedAt,
  });

  factory Announcement.fromJson(Map<String, dynamic> json) {
    return Announcement(
      id: json['id'],
      classId: json['class_id'],
      authorId: json['author_id'],
      author: json['author'],
      content: json['content'],
      attachment: json['attachment'],
      allowComments: json['allow_comments'] ?? false,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
    );
  }
}
