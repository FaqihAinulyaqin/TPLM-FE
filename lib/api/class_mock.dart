import '../models/class.dart';

class ClassAPIMock {
  // Simulasi pengambilan data kelas
  static Future<List<ClassRoom>> getMyClasses() async {
    await Future.delayed(const Duration(seconds: 2)); // Simulasi delay network
    var classes = [
      ClassRoom(
        id: 1,
        name: 'Matematika Kelas 5A',
        teacher: 'Ibu Siti',
        code: 'MAT5A',
        teacherId: 1,
        createdAt: DateTime.now(),
      ),
      ClassRoom(
        id: 2,
        name: 'Bahasa Indonesia Kelas 5B',
        teacher: 'Pak Ahmad',
        code: 'BIN5B',
        teacherId: 2,
        createdAt: DateTime.now(),
      ),
      ClassRoom(
        id: 3,
        name: 'IPA Kelas 5A',
        teacher: 'Ibu Rani',
        code: 'IPA5A',
        teacherId: 3,
        createdAt: DateTime.now(),
      ),
    ];

    // Mock classes
    return classes;
  }
}
