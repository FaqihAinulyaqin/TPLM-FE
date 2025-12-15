import 'package:flutter/material.dart';
import 'package:lms_sdn_227_margut/api/class_member_api.dart';
import 'package:lms_sdn_227_margut/models/class_member.dart';
import 'package:lms_sdn_227_margut/utils/error_handler.dart';

class ClassMembersPage extends StatefulWidget {
  final int classId;
  final String className;
  final bool isEmbedded;

  const ClassMembersPage({
    super.key,
    required this.classId,
    required this.className,
    this.isEmbedded = false,
  });

  @override
  State<ClassMembersPage> createState() => _ClassMembersPageState();
}

class _ClassMembersPageState extends State<ClassMembersPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<ClassMember> allMembers = [];
  List<ClassMember> teachers = [];
  List<ClassMember> students = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadMembers();
  }

  Future<void> _loadMembers() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final List<ClassMember> allMembersResult =
          await ClassMemberAPI.getClassMembers(widget.classId);
      final List<ClassMember> teachersResult = await ClassMemberAPI.getTeachers(
        widget.classId,
      );
      final List<ClassMember> studentsResult = await ClassMemberAPI.getStudents(
        widget.classId,
      );

      if (!mounted) return;

      setState(() {
        allMembers = allMembersResult;
        teachers = teachersResult;
        students = studentsResult;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(ErrorHandler.getErrorMessage(e))));
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isEmbedded) {
      return _buildScaffold(withAppBar: false);
    }
    return _buildScaffold(withAppBar: true);
  }

  Widget _buildScaffold({required bool withAppBar}) {
    return Scaffold(
      appBar: withAppBar
          ? AppBar(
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
                    'Anggota Kelas',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF164863),
                    ),
                  ),
                  Text(
                    widget.className,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
              bottom: TabBar(
                controller: _tabController,
                labelColor: const Color(0xFF164863),
                unselectedLabelColor: Colors.grey,
                indicatorColor: const Color(0xFF164863),
                tabs: [
                  Tab(text: 'Guru (${teachers.length})'),
                  Tab(text: 'Siswa (${students.length})'),
                ],
              ),
            )
          : PreferredSize(
              preferredSize: const Size.fromHeight(48),
              child: Container(
                color: Colors.white,
                child: TabBar(
                  controller: _tabController,
                  labelColor: const Color(0xFF164863),
                  unselectedLabelColor: Colors.grey,
                  indicatorColor: const Color(0xFF164863),
                  tabs: [
                    Tab(text: 'Guru (${teachers.length})'),
                    Tab(text: 'Siswa (${students.length})'),
                  ],
                ),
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
                // Tab 1: Guru
                teachers.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.person_outline,
                              size: 64,
                              color: Colors.grey[300],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Belum ada guru',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: teachers.length,
                        padding: const EdgeInsets.all(16),
                        itemBuilder: (context, index) {
                          final teacher = teachers[index];
                          return MemberCard(member: teacher, role: 'Guru');
                        },
                      ),
                // Tab 2: Siswa
                students.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.people_outline,
                              size: 64,
                              color: Colors.grey[300],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Belum ada siswa',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: students.length,
                        padding: const EdgeInsets.all(16),
                        itemBuilder: (context, index) {
                          final student = students[index];
                          return MemberCard(member: student, role: 'Siswa');
                        },
                      ),
              ],
            ),
    );
  }
}

class MemberCard extends StatelessWidget {
  final ClassMember member;
  final String role;

  const MemberCard({super.key, required this.member, required this.role});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFF164863).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  member.name[0].toUpperCase(),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF164863),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    member.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF164863),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    role,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }
}
