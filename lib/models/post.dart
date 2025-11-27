class Post {
  final int id;
  final int topicId;
  final int authorId;
  final String author;
  final String content;
  final String? attachment; // URL file jika ada
  final bool allowComments;
  final DateTime createdAt;

  Post({
    required this.id,
    required this.topicId,
    required this.authorId,
    required this.author,
    required this.content,
    this.attachment,
    required this.allowComments,
    required this.createdAt,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      topicId: json['topic_id'],
      authorId: json['author_id'],
      author: json['author'],
      content: json['content'],
      attachment: json['attachment'],
      allowComments: json['allow_comments'] ?? false,
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
