import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../providers/student_provider.dart';
import 'tabs/attendance_tab.dart';
import 'tabs/timetable_tab.dart';
import 'tabs/results_tab.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const String routeName = '/home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabController = TabController(length: 3, vsync: this);

  @override
  void initState() {
    super.initState();
    final auth = context.read<AuthProvider>();
    if (auth.student != null) {
      context.read<StudentProvider>().loadAll(auth.student!.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome, ${auth.student?.name ?? ''}'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Attendance', icon: Icon(Icons.check_circle_outline)),
            Tab(text: 'Timetable', icon: Icon(Icons.schedule)),
            Tab(text: 'Results', icon: Icon(Icons.assessment)),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () async {
              await context.read<AuthProvider>().logout();
              if (!mounted) return;
              Navigator.pushReplacementNamed(context, LoginScreen.routeName);
            },
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          )
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          AttendanceTab(),
          TimetableTab(),
          ResultsTab(),
        ],
      ),
    );
  }
}


