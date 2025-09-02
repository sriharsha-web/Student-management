import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/student_provider.dart';

class AttendanceTab extends StatelessWidget {
  const AttendanceTab({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<StudentProvider>();
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    final records = provider.attendance;
    if (records.isEmpty) {
      return const Center(child: Text('No attendance records'));
    }
    final presentCount = records.where((r) => r.present).length;
    final percentage = records.isEmpty ? 0.0 : (presentCount / records.length * 100.0);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text('Attendance: ${percentage.toStringAsFixed(1)}%'),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: records.length,
            itemBuilder: (_, i) {
              final r = records[i];
              return ListTile(
                leading: Icon(r.present ? Icons.check_circle : Icons.cancel, color: r.present ? Colors.green : Colors.red),
                title: Text('${r.date.toLocal()}'.split(' ')[0]),
                subtitle: Text(r.present ? 'Present' : 'Absent'),
              );
            },
          ),
        ),
      ],
    );
  }
}


