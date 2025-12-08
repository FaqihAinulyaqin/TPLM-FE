import 'package:flutter/material.dart';
import '../views/class_detail.dart';

class ClassCard extends StatelessWidget {
  final int classId;
  final String className;
  final String teacherName;
  final String classCode;
  final VoidCallback onTap;
  final bool isTeacher;

  const ClassCard({
    super.key,
    required this.classId,
    required this.className,
    required this.teacherName,
    required this.classCode,
    required this.onTap,
    this.isTeacher = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFFDDF2FD),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Color(0xFF427D9D), width: 1),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Color(0xFF164863).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(Icons.class_, color: Color(0xFF164863), size: 28),
        ),
        title: Text(
          className,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text('Guru: $teacherName', style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 2),
            Text(
              'Kode: $classCode',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        isThreeLine: true,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ClassDetailPage(
                classId: classId,
                className: className,
                teacherName: teacherName,
                isTeacher: isTeacher,
              ),
            ),
          );
        },
      ),
    );
  }
}
