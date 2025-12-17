import 'package:flutter/material.dart';
import 'package:lms_sdn_227_margut/models/announcement.dart';
import 'package:intl/intl.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:lms_sdn_227_margut/utils/download_callback.dart';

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

  Future<void> _downloadFile(BuildContext context) async {
    try {
      // Get Downloads directory (user accessible)
      final directory = await getExternalStorageDirectory();
      final downloadPath = '${directory?.path}/Downloads';

      // Create Downloads folder if not exists
      final downloadDir = Directory(downloadPath);
      if (!await downloadDir.exists()) {
        await downloadDir.create(recursive: true);
      }

      // Build download URL
      final apiHost = dotenv.env['API_HOST'] ?? '';
      final filename = attachment.filePath.split('/').last;
      final downloadUrl = '$apiHost/attachments/$filename';

      print('Download URL: $downloadUrl');
      print('Save path: $downloadPath');

      // Setup callback untuk detect download completion
      FlutterDownloader.registerCallback(AppDownloadCallback.callback);

      // Start download
      final taskId = await FlutterDownloader.enqueue(
        url: downloadUrl,
        savedDir: downloadPath,
        fileName: attachment.fileName,
        showNotification: true,
        openFileFromNotification: false,
      );

      if (taskId != null) {
        if (!context.mounted) return;

        // Show snackbar dengan info lokasi penyimpanan
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Mengunduh file...'),
                const SizedBox(height: 4),
                Text(
                  'Lokasi: $downloadPath',
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
            duration: const Duration(seconds: 3),
            action: SnackBarAction(label: 'OK', onPressed: () {}),
          ),
        );
      }
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal mengunduh: $e'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isImage = attachment.fileType.contains('image');
    final previewUrl = _buildPreviewUrl();

    return Column(
      children: [
        // Image preview if it's an image
        if (isImage)
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                previewUrl,
                fit: BoxFit.cover,
                height: 200,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 200,
                    color: Colors.grey[200],
                    child: const Center(child: Icon(Icons.image_not_supported)),
                  );
                },
              ),
            ),
          ),

        // File info and download button
        Container(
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
                onPressed: () => _downloadFile(context),
                icon: const Icon(Icons.download),
                color: const Color(0xFF164863),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _buildPreviewUrl() {
    final apiHost = dotenv.env['API_HOST'] ?? 'http://localhost:8000/api';
    final baseUrl = apiHost.replaceAll('/api', '');
    final filename = attachment.filePath.split('/').last;
    return '$baseUrl/storage/attachments/$filename';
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
