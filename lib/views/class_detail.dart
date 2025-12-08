import 'package:flutter/material.dart';
import 'package:lms_sdn_227_margut/api/announcement_api.dart';
import 'package:lms_sdn_227_margut/models/announcement.dart';
import 'package:intl/intl.dart';
import 'announcement_detail.dart';
import 'class_tasks.dart';
import 'class_members.dart';
import 'class_forum.dart';
import 'create_material.dart';
import 'create_assignment.dart';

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

class _ClassDetailPageState extends State<ClassDetailPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<Announcement> announcements = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadAnnouncements();
  }

  Future<void> _loadAnnouncements() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final result = await AnnouncementAPI.getAnnouncements(widget.classId);

      if (!mounted) return;

      setState(() {
        announcements = result;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gagal memuat pengumuman: $e')));
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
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
    _tabController.dispose();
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
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF164863),
          unselectedLabelColor: Colors.grey,
          indicatorColor: const Color(0xFF164863),
          tabs: const [
            Tab(text: 'Pengumuman'),
            Tab(text: 'Tugas'),
          ],
        ),
      ),
      body: _isLoading
          ? Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF164863)),
              ),
            )
          : TabBarView(
              controller: _tabController,
              children: [
                // Tab 1: Pengumuman
                announcements.isEmpty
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
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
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
                                    builder: (context) =>
                                        AnnouncementDetailPage(
                                          classId: widget.classId,
                                          announcement: announcement,
                                        ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                // Tab 2: Tugas
                ClassTasksPage(
                  classId: widget.classId,
                  className: widget.className,
                ),
              ],
            ),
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
                icon: Icons.chat_bubble_outline,
                label: 'Forum',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ClassForumPage(
                        classId: widget.classId,
                        className: widget.className,
                      ),
                    ),
                  );
                },
              ),
              if (widget.isTeacher)
                _buildBottomNavItem(
                  icon: Icons.add_circle_outline,
                  label: 'Tambah',
                  onTap: _showAddOptionsBottomSheet,
                  isHighlight: true,
                ),
              _buildBottomNavItem(
                icon: Icons.assignment_outlined,
                label: 'Tugas',
                onTap: () {
                  _tabController.animateTo(1);
                },
              ),
              _buildBottomNavItem(
                icon: Icons.people_outline,
                label: 'Anggota',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ClassMembersPage(
                        classId: widget.classId,
                        className: widget.className,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isHighlight = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: isHighlight
                ? BoxDecoration(
                    color: const Color(0xFF164863).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  )
                : null,
            child: Icon(
              icon,
              color: isHighlight ? const Color(0xFF164863) : Colors.grey[600],
              size: 24,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: isHighlight ? const Color(0xFF164863) : Colors.grey[600],
              fontWeight: isHighlight ? FontWeight.bold : FontWeight.normal,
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
    final dateFormat = DateFormat('d MMM yyyy HH:mm', 'id_ID');
    final formattedDate = dateFormat.format(announcement.createdAt);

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
}
