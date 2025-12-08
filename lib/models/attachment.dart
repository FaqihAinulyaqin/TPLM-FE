class Attachment {
  final int id;
  final int announcementId;
  final String fileName;
  final String filePath;
  final String fileType;
  final DateTime createdAt;

  Attachment({
    required this.id,
    required this.announcementId,
    required this.fileName,
    required this.filePath,
    required this.fileType,
    required this.createdAt,
  });

  factory Attachment.fromJson(Map<String, dynamic> json) {
    return Attachment(
      id: json['id'],
      announcementId: json['announcement_id'],
      fileName: json['file_name'],
      filePath: json['file_path'],
      fileType: json['file_type'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
