class Topic {
  final int id;
  final int classId;
  final String type; // 'tugas', 'quiz', 'materi'
  final String title;
  final DateTime createdAt;

  Topic({
    required this.id,
    required this.classId,
    required this.type,
    required this.title,
    required this.createdAt,
  });

  factory Topic.fromJson(Map<String, dynamic> json) {
    return Topic(
      id: json['id'],
      classId: json['class_id'],
      type: json['type'],
      title: json['title'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
