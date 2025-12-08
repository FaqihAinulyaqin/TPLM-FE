import 'package:flutter/material.dart';
import 'package:lms_sdn_227_margut/models/announcement.dart';
import 'package:intl/intl.dart';

class AnnouncementWidget extends StatelessWidget {
  final Announcement announcement;

  const AnnouncementWidget({super.key, required this.announcement});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('d MMM yyyy HH:mm', 'id_ID');
    final formattedDate = dateFormat.format(announcement.createdAt);

    return SingleChildScrollView(
      child: Column(
        children: [
          // Header dengan info pengumuman
          Container(
            color: const Color(0xFFF0F7FF),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: const Color(0xFF164863).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.notifications_active,
                        color: const Color(0xFF164863),
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            announcement.author,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF164863),
                            ),
                          ),
                          Text(
                            formattedDate,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Title
                Text(
                  announcement.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 12),
                // Description
                Text(
                  announcement.description ?? announcement.title,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    height: 1.6,
                  ),
                ),
                // Type badge
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _getTypeColor(announcement.type),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _getTypeLabel(announcement.type),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Attachments section
          if (announcement.attachments.isNotEmpty) ...[
            const Divider(),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Lampiran',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: announcement.attachments.length,
                    itemBuilder: (context, index) {
                      final attachment = announcement.attachments[index];
                      return AttachmentItem(attachment: attachment);
                    },
                  ),
                ],
              ),
            ),
          ],
          // Comments info
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(
                  announcement.allowComments
                      ? Icons.comment
                      : Icons.comment_outlined,
                  color: announcement.allowComments
                      ? Colors.green
                      : Colors.grey,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  announcement.allowComments
                      ? 'Komentar diizinkan'
                      : 'Komentar tidak diizinkan',
                  style: TextStyle(
                    fontSize: 14,
                    color: announcement.allowComments
                        ? Colors.green
                        : Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getTypeColor(String type) {
    switch (type.toLowerCase()) {
      case 'material':
        return Colors.blue;
      case 'assignment':
        return Colors.orange;
      case 'quiz':
        return Colors.purple;
      case 'question':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  String _getTypeLabel(String type) {
    switch (type.toLowerCase()) {
      case 'material':
        return 'Materi';
      case 'assignment':
        return 'Tugas';
      case 'quiz':
        return 'Quiz';
      case 'question':
        return 'Pertanyaan';
      default:
        return type;
    }
  }
}

class AttachmentItem extends StatelessWidget {
  final dynamic attachment;

  const AttachmentItem({super.key, required this.attachment});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            _getFileIcon(attachment.fileType),
            color: _getFileColor(attachment.fileType),
            size: 28,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  attachment.fileName,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  attachment.fileType,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            onPressed: () {
              // TODO: Implement download functionality
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Download akan segera tersedia')),
              );
            },
            icon: const Icon(Icons.download),
            color: const Color(0xFF164863),
          ),
        ],
      ),
    );
  }

  IconData _getFileIcon(String fileType) {
    if (fileType.contains('pdf')) return Icons.picture_as_pdf;
    if (fileType.contains('image')) return Icons.image;
    if (fileType.contains('word') || fileType.contains('document')) {
      return Icons.description;
    }
    if (fileType.contains('sheet') || fileType.contains('excel')) {
      return Icons.table_chart;
    }
    if (fileType.contains('presentation')) return Icons.slideshow;
    if (fileType.contains('zip') || fileType.contains('rar')) {
      return Icons.folder_zip;
    }
    return Icons.attachment;
  }

  Color _getFileColor(String fileType) {
    if (fileType.contains('pdf')) return Colors.red;
    if (fileType.contains('image')) return Colors.green;
    if (fileType.contains('word') || fileType.contains('document')) {
      return Colors.blue;
    }
    if (fileType.contains('sheet') || fileType.contains('excel')) {
      return Colors.greenAccent;
    }
    if (fileType.contains('presentation')) return Colors.orange;
    if (fileType.contains('zip') || fileType.contains('rar')) {
      return Colors.purple;
    }
    return Colors.grey;
  }
}
