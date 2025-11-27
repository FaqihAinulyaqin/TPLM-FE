class ClassMember {
  final int id;
  final int classId;
  final int userId;
  final String userName;
  final String role; // 'guru' atau 'murid'
  final DateTime joinedAt;

  ClassMember({
    required this.id,
    required this.classId,
    required this.userId,
    required this.userName,
    required this.role,
    required this.joinedAt,
  });

  factory ClassMember.fromJson(Map<String, dynamic> json) {
    return ClassMember(
      id: json['id'],
      classId: json['class_id'],
      userId: json['user_id'],
      userName: json['user_name'],
      role: json['role'],
      joinedAt: DateTime.parse(json['joined_at']),
    );
  }
}
