import 'package:flutter/foundation.dart';

import '../models/attendance.dart';
import '../models/result.dart';
import '../models/timetable.dart';
import '../services/student_service.dart';

class StudentProvider extends ChangeNotifier {
  final StudentService _service = StudentService();

  List<AttendanceRecord> _attendance = const [];
  List<TimetableEntry> _timetable = const [];
  List<ResultItem> _results = const [];
  bool _loading = false;

  List<AttendanceRecord> get attendance => _attendance;
  List<TimetableEntry> get timetable => _timetable;
  List<ResultItem> get results => _results;
  bool get isLoading => _loading;

  Future<void> loadAll(String studentId) async {
    _loading = true;
    notifyListeners();
    try {
      final attendanceFuture = _service.getAttendance(studentId);
      final timetableFuture = _service.getTimetable(studentId);
      final resultsFuture = _service.getResults(studentId);
      final values = await Future.wait([attendanceFuture, timetableFuture, resultsFuture]);
      _attendance = values[0] as List<AttendanceRecord>;
      _timetable = values[1] as List<TimetableEntry>;
      _results = values[2] as List<ResultItem>;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}


