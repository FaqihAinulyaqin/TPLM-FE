import 'package:flutter/material.dart';
import 'package:lms_sdn_227_margut/models/class.dart';
import 'package:lms_sdn_227_margut/providers/api_provider.dart';
import '../widgets/app_sidebar.dart';
import '../widgets/class_card.dart';
import '../models/user.dart';
import 'create_class.dart';
import 'join_class.dart';
import 'login.dart';

class DashboardPage extends StatefulWidget {
  final User user;

  const DashboardPage({super.key, required this.user});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  List<ClassRoom> classroom = [];
  bool _isLoading = false;

  Future<void> _refreshClasses() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final result = await APIProvider.getMyClasses();

      if (!mounted) return;

      setState(() {
        classroom = result;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gagal memuat kelas: $e')));
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _handleLogout() async {
    showDialog(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Apakah Anda yakin ingin logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
              );
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _refreshClasses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppSidebar(onClose: () => Navigator.pop(context)),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFFFFF),
        elevation: 0,
        // title: const Text(
        //   'Dashboard',
        //   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        // ),
        centerTitle: false,
        actions: [
          PopupMenuButton<String>(
            position: PopupMenuPosition.under,
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(
                value: 'profile',
                child: Row(
                  children: [
                    Icon(Icons.person, size: 20),
                    SizedBox(width: 8),
                    Text('Profil'),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem<String>(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout, size: 20, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Logout', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ],
            onSelected: (String value) {
              if (value == 'logout') {
                _handleLogout();
              }
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: CircleAvatar(
                  radius: 20,
                  backgroundColor: Color(0xFF164863).withValues(alpha: 0.1),
                  child: Icon(Icons.person, color: Color(0xFF164863), size: 24),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Halo, ${widget.user.name}!',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.user.role == 'guru'
                      ? 'Kelola kelas Anda di sini'
                      : 'Lihat kelas yang Anda ikuti',
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),
          ),
          Expanded(
            child: _isLoading
                ? Center(
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Color(0xFF164863),
                      ),
                    ),
                  )
                : classroom.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.class_, size: 64, color: Colors.grey[300]),
                        const SizedBox(height: 16),
                        Text(
                          widget.user.role == 'guru'
                              ? 'Belum ada kelas'
                              : 'Belum bergabung dengan kelas',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: classroom.length,
                    itemBuilder: (context, index) {
                      final classData = classroom[index];
                      return ClassCard(
                        classId: classData.id,
                        className: classData.name,
                        teacherName: classData.teacher,
                        classCode: classData.code,
                        onTap: () {},
                        isTeacher: widget.user.role == 'guru',
                      );
                    },
                  ),
          ),
        ],
      ),
      // floatingActionButton: FloatingActionButton.extended(
      //   onPressed: () {
      //     if (widget.user.role == 'guru') {
      //       Navigator.push(
      //         context,
      //         MaterialPageRoute(
      //           builder: (context) => CreateClassPage(user: widget.user),
      //         ),
      //       );
      //     } else {
      //       Navigator.push(
      //         context,
      //         MaterialPageRoute(
      //           builder: (context) => JoinClassPage(user: widget.user),
      //         ),
      //       );
      //     }
      //   },
      //   backgroundColor: const Color(0xFF164863),
      //   icon: Icon(
      //     widget.user.role == 'guru' ? Icons.add : Icons.login,
      //     color: Color(0xFFFFFFFF),
      //   ),
      //   label: Text(
      //     widget.user.role == 'guru' ? 'Buat Kelas' : 'Bergabung',
      //     style: TextStyle(color: Color(0xFFFFFFFF)),
      //   ),
      // ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          if (widget.user.role == 'guru') {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CreateClassPage(user: widget.user),
              ),
            );

            if (result != null && mounted) {
              setState(() {
                classroom.add(result);
              });
            }
          } else {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => JoinClassPage(user: widget.user),
              ),
            );

            if (result != null && mounted) {
              setState(() {
                classroom.add(result);
              });
            }
          }
        },
        backgroundColor: const Color(0xFF164863),
        icon: Icon(
          widget.user.role == 'guru' ? Icons.add : Icons.login,
          color: Colors.white,
        ),
        label: Text(
          widget.user.role == 'guru' ? 'Buat Kelas' : 'Bergabung',
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
