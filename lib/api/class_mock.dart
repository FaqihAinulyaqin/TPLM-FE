import '../models/class.dart';

class ClassAPIMock {
  // Simulasi pengambilan data kelas
  static Future<List<ClassRoom>> getMyClasses() async {
    await Future.delayed(const Duration(seconds: 2)); // Simulasi delay network
    var classes = [
      ClassRoom(
        id: 1,
        name: 'Matematika Kelas 5A',
        description: 'Kelas Matematika untuk siswa kelas 5A',
        subject: 'Matematika',
        classCode: 'MAT5A',
        teacherName: 'Ibu Siti',
        teacherId: 1,
        createdAt: DateTime.now(),
      ),
      ClassRoom(
        id: 2,
        name: 'Bahasa Indonesia Kelas 5B',
        description: 'Kelas Bahasa Indonesia untuk siswa kelas 5B',
        subject: 'Bahasa Indonesia',
        classCode: 'BIN5B',
        teacherName: 'Pak Ahmad',
        teacherId: 2,
        createdAt: DateTime.now(),
      ),
      ClassRoom(
        id: 3,
        name: 'IPA Kelas 5A',
        description: 'Kelas IPA untuk siswa kelas 5A',
        subject: 'IPA',
        classCode: 'IPA5A',
        teacherName: 'Ibu Rani',
        teacherId: 3,
        createdAt: DateTime.now(),
      ),
    ];

    // Mock classes
    return classes;
  }
}
