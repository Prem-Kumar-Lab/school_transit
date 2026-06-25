import '../models/student.dart';

class StudentService {

  static final List<Student> students = [];

  static void addStudent(Student student) {
    students.add(student);
  }
}