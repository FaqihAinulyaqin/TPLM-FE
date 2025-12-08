import 'package:flutter/material.dart';

class ClassForumPage extends StatefulWidget {
  final int classId;
  final String className;
  final bool isEmbedded;

  const ClassForumPage({
    super.key,
    required this.classId,
    required this.className,
    this.isEmbedded = false,
  });

  @override
  State<ClassForumPage> createState() => _ClassForumPageState();
}

class _ClassForumPageState extends State<ClassForumPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.isEmbedded
          ? null
          : AppBar(
              backgroundColor: const Color(0xFFFFFFFF),
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Color(0xFF164863)),
                onPressed: () => Navigator.pop(context),
              ),
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Forum - ${widget.className}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF164863),
                    ),
                  ),
                ],
              ),
            ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.chat_bubble_outline, size: 64, color: Colors.grey[300]),
            const SizedBox(height: 16),
            Text(
              'Belum ada forum',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }
}
