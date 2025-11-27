class ClassRoom {
  final int id;
  final String name;
  final String code; // kode untuk join
  final int teacherId;
  final String teacher; // nama guru
  final DateTime createdAt;

  ClassRoom({
    required this.id,
    required this.name,
    required this.code,
    required this.teacherId,
    required this.teacher,
    required this.createdAt,
  });

  factory ClassRoom.fromJson(Map<String, dynamic> json) {
    return ClassRoom(
      id: json['id'],
      name: json['name'],
      code: json['code'],
      teacherId: json['teacher_id'],
      teacher: json['teacher'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
