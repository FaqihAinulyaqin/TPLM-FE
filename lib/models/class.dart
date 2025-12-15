class ClassRoom {
  final int id;
  final String name;
  final String? description;
  final String subject;
  final String classCode; // kode untuk join
  final int teacherId;
  final String? teacherName; // nama guru
  final DateTime createdAt;

  ClassRoom({
    required this.id,
    required this.name,
    this.description,
    required this.subject,
    required this.classCode,
    required this.teacherId,
    this.teacherName,
    required this.createdAt,
  });

  factory ClassRoom.fromJson(Map<String, dynamic> json) {
    // Handle teacher - could be string or object
    String? teacherName;
    if (json['teacher'] is String) {
      teacherName = json['teacher'];
    } else if (json['teacher'] is Map) {
      teacherName = json['teacher']['name'];
    }

    return ClassRoom(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      subject: json['subject'],
      classCode: json['class_code'],
      teacherId: json['teacher_id'],
      teacherName: teacherName,
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
