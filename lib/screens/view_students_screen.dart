import 'package:flutter/material.dart';
import '../services/student_service.dart';

class ViewStudentsScreen extends StatelessWidget {
  const ViewStudentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Students"),
      ),
      body: ListView.builder(
        itemCount: StudentService.students.length,
        itemBuilder: (context, index) {

          final student = StudentService.students[index];

          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              title: Text(student.name),
              subtitle: Text(
                "${student.grade} - ${student.section}",
              ),
            ),
          );
        },
      ),
    );
  }
}