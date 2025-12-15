class ClassMember {
  final int id;
  final String name;
  final String email;
  final String role; // 'teacher' atau 'student'

  ClassMember({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
  });

  factory ClassMember.fromJson(Map<String, dynamic> json) {
    return ClassMember(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      role: json['role'],
    );
  }
}
