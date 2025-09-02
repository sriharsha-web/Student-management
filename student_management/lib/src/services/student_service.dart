import '../models/attendance.dart';
import '../models/result.dart';
import '../models/timetable.dart';

class StudentService {
  Future<List<AttendanceRecord>> getAttendance(String studentId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final now = DateTime.now();
    return List.generate(10, (i) {
      return AttendanceRecord(date: now.subtract(Duration(days: i)), present: i % 3 != 0);
    });
  }

  Future<List<TimetableEntry>> getTimetable(String studentId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final today = DateTime.now();
    return [
      TimetableEntry(subject: 'Math', room: 'A101', start: DateTime(today.year, today.month, today.day, 9), end: DateTime(today.year, today.month, today.day, 10)),
      TimetableEntry(subject: 'Physics', room: 'B202', start: DateTime(today.year, today.month, today.day, 11), end: DateTime(today.year, today.month, today.day, 12)),
      TimetableEntry(subject: 'Chemistry', room: 'C303', start: DateTime(today.year, today.month, today.day, 14), end: DateTime(today.year, today.month, today.day, 15)),
    ];
  }

  Future<List<ResultItem>> getResults(String studentId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return const [
      ResultItem(subject: 'Math', marks: 84, maxMarks: 100),
      ResultItem(subject: 'Physics', marks: 78, maxMarks: 100),
      ResultItem(subject: 'Chemistry', marks: 91, maxMarks: 100),
    ];
  }
}


