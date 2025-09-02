import '../models/student.dart';

class AuthService {
  Student? _currentUser;

  Student? get currentUser => _currentUser;

  Future<Student?> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 600));
    if (email.isNotEmpty && password.isNotEmpty) {
      _currentUser = Student(id: 'S12345', name: 'John Doe', email: email);
      return _currentUser;
    }
    return null;
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _currentUser = null;
  }
}


