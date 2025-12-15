import 'package:flutter/material.dart';
import 'package:lms_sdn_227_margut/api/announcement_api.dart';
import 'package:lms_sdn_227_margut/models/announcement.dart';
import 'package:lms_sdn_227_margut/utils/error_handler.dart';
import 'announcement_detail.dart';
import 'class_members.dart';
import 'class_forum.dart';
import 'create_material.dart';
import 'create_assignment.dart';

enum ClassDetailTab { announcements, tasks, members, forum }

class ClassDetailPage extends StatefulWidget {
  final int classId;
  final String className;
  final String teacherName;
  final bool isTeacher;

  const ClassDetailPage({
    super.key,
    required this.classId,
    required this.className,
    required this.teacherName,
    this.isTeacher = false,
  });

  @override
  State<ClassDetailPage> createState() => _ClassDetailPageState();
}

class _ClassDetailPageState extends State<ClassDetailPage> {
  ClassDetailTab _currentTab = ClassDetailTab.announcements;
  List<Announcement> announcements = [];
  List<Announcement> tasks = [];

  @override
  void initState() {
    super.initState();
    _loadAnnouncements();
  }

  Future<void> _loadAnnouncements() async {
    try {
      final result = await AnnouncementAPI.getAnnouncements(widget.classId);

      if (!mounted) return;

      final taskList = result.where((a) => a.type == 'assignment').toList();

      setState(() {
        announcements = result;
        tasks = taskList;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(ErrorHandler.getErrorMessage(e))));
    }
  }

  void _showAddOptionsBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.only(bottom: 16),
              child: Text(
                'Pilih Jenis Konten',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF164863),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(
                Icons.description_outlined,
                color: Color(0xFF164863),
              ),
              title: const Text('Materi'),
              subtitle: const Text('Tambahkan materi pembelajaran'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        CreateMaterialPage(classId: widget.classId),
                  ),
                ).then((value) {
                  if (value == true) {
                    _loadAnnouncements();
                  }
                });
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.assignment_outlined,
                color: Color(0xFF164863),
              ),
              title: const Text('Tugas'),
              subtitle: const Text('Buat tugas untuk siswa'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        CreateAssignmentPage(classId: widget.classId),
                  ),
                ).then((value) {
                  if (value == true) {
                    _loadAnnouncements();
                  }
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
              widget.className,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF164863),
              ),
            ),
            Text(
              'Guru: ${widget.teacherName}',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
      body: _buildContent(),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildBottomNavItem(
                icon: Icons.notifications_outlined,
                label: 'Pengumuman',
                isActive: _currentTab == ClassDetailTab.announcements,
                onTap: () {
                  setState(() {
                    _currentTab = ClassDetailTab.announcements;
                  });
                },
              ),
              _buildBottomNavItem(
                icon: Icons.assignment_outlined,
                label: 'Tugas',
                isActive: _currentTab == ClassDetailTab.tasks,
                onTap: () {
                  setState(() {
                    _currentTab = ClassDetailTab.tasks;
                  });
                },
              ),
              if (widget.isTeacher)
                _buildBottomNavItem(
                  icon: Icons.add_circle_outline,
                  label: 'Tambah',
                  isHighlight: true,
                  onTap: _showAddOptionsBottomSheet,
                ),
              _buildBottomNavItem(
                icon: Icons.people_outline,
                label: 'Anggota',
                isActive: _currentTab == ClassDetailTab.members,
                onTap: () {
                  setState(() {
                    _currentTab = ClassDetailTab.members;
                  });
                },
              ),
              _buildBottomNavItem(
                icon: Icons.chat_bubble_outline,
                label: 'Forum',
                isActive: _currentTab == ClassDetailTab.forum,
                onTap: () {
                  setState(() {
                    _currentTab = ClassDetailTab.forum;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    switch (_currentTab) {
      case ClassDetailTab.announcements:
        return _buildAnnouncementsTab();
      case ClassDetailTab.tasks:
        return _buildTasksTab();
      case ClassDetailTab.members:
        return _buildMembersTab();
      case ClassDetailTab.forum:
        return _buildForumTab();
    }
  }

  Widget _buildAnnouncementsTab() {
    return announcements.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.notifications_none,
                  size: 64,
                  color: Colors.grey[300],
                ),
                const SizedBox(height: 16),
                Text(
                  'Belum ada pengumuman',
                  style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                ),
              ],
            ),
          )
        : RefreshIndicator(
            onRefresh: _loadAnnouncements,
            color: const Color(0xFF164863),
            child: ListView.builder(
              itemCount: announcements.length,
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) {
                final announcement = announcements[index];
                return AnnouncementCard(
                  announcement: announcement,
                  classId: widget.classId,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AnnouncementDetailPage(
                          classId: widget.classId,
                          announcement: announcement,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          );
  }

  Widget _buildTasksTab() {
    return tasks.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.assignment_outlined,
                  size: 64,
                  color: Colors.grey[300],
                ),
                const SizedBox(height: 16),
                Text(
                  'Belum ada tugas',
                  style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                ),
              ],
            ),
          )
        : RefreshIndicator(
            onRefresh: _loadAnnouncements,
            color: const Color(0xFF164863),
            child: ListView.builder(
              itemCount: tasks.length,
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) {
                final task = tasks[index];
                return TaskCard(task: task);
              },
            ),
          );
  }

  Widget _buildMembersTab() {
    return ClassMembersPage(
      classId: widget.classId,
      className: widget.className,
      isEmbedded: true,
    );
  }

  Widget _buildForumTab() {
    return ClassForumPage(
      classId: widget.classId,
      className: widget.className,
      isEmbedded: true,
    );
  }

  Widget _buildBottomNavItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isActive = false,
    bool isHighlight = false,
  }) {
    final isActive_ = isActive || isHighlight;
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: isActive_
                ? BoxDecoration(
                    color: const Color(0xFF164863).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  )
                : null,
            child: Icon(
              icon,
              color: isActive_ ? const Color(0xFF164863) : Colors.grey[600],
              size: 24,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: isActive_ ? const Color(0xFF164863) : Colors.grey[600],
              fontWeight: isActive_ ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

class AnnouncementCard extends StatelessWidget {
  final Announcement announcement;
  final int classId;
  final VoidCallback onTap;

  const AnnouncementCard({
    super.key,
    required this.announcement,
    required this.classId,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Format date safely without locale
    final createdDate = announcement.createdAt;
    final formattedDate =
        '${createdDate.day} ${_getMonthName(createdDate.month)} ${createdDate.year} '
        '${createdDate.hour.toString().padLeft(2, '0')}:${createdDate.minute.toString().padLeft(2, '0')}';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: const Color(0xFF164863).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.notifications_active,
                      color: const Color(0xFF164863),
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          announcement.author,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF164863),
                          ),
                        ),
                        Text(
                          formattedDate,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                announcement.description ?? announcement.title,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 14, color: Colors.black87),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  if (announcement.allowComments)
                    Row(
                      children: [
                        Icon(
                          Icons.comment_outlined,
                          size: 16,
                          color: Colors.grey[600],
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Komentar diizinkan',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    )
                  else
                    Text(
                      'Komentar tidak diizinkan',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  const Spacer(),
                  Text(
                    'Selengkapnya →',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF164863),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getMonthName(int month) {
    const monthNames = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];
    return monthNames[month - 1];
  }
}

class TaskCard extends StatelessWidget {
  final Announcement task;

  const TaskCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    // Format date safely without locale
    final createdDate = task.createdAt;
    final formattedDate =
        '${createdDate.day} ${_getMonthName(createdDate.month)} ${createdDate.year}';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE63946).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.assignment,
                    color: Color(0xFFE63946),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        task.title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF164863),
                        ),
                      ),
                      Text(
                        task.author,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              task.description ?? '',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13, color: Colors.black87),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  size: 14,
                  color: Colors.grey[600],
                ),
                const SizedBox(width: 4),
                Text(
                  formattedDate,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                const Spacer(),
                if (task.attachments.isNotEmpty)
                  Row(
                    children: [
                      Icon(Icons.attachment, size: 14, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(
                        '${task.attachments.length} file',
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _getMonthName(int month) {
    const monthNames = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];
    return monthNames[month - 1];
  }
}
