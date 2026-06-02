import 'package:hive/hive.dart';

import '../models/student_model.dart';

class StudentService {
  static final StudentService _instance = StudentService._internal();

  late Box<Student> _studentBox;

  StudentService._internal();

  factory StudentService() {
    return _instance;
  }

  void init() {
    _studentBox = Hive.box<Student>('students');
  }

  List<Student> getAllStudents() {
    return _studentBox.values.toList();
  }

  List<Student> searchStudents(String query) {
    final students = _studentBox.values.toList();
    if (query.isEmpty) return students;
    
    return students
        .where((student) =>
            student.name.toLowerCase().contains(query.toLowerCase()) ||
            student.department.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  Future<void> addStudent(Student student) async {
    await _studentBox.add(student);
  }

  Future<void> updateStudent(int index, Student student) async {
    await _studentBox.putAt(index, student);
  }

  Future<void> deleteStudent(int index) async {
    await _studentBox.deleteAt(index);
  }

  Student? getStudent(int index) {
    if (index < _studentBox.length) {
      return _studentBox.getAt(index);
    }
    return null;
  }

  int getStudentCount() {
    return _studentBox.length;
  }

  Future<void> clearAllStudents() async {
    await _studentBox.clear();
  }
}
