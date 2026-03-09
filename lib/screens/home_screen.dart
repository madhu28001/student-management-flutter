import 'package:flutter/material.dart';
import '../models/student.dart';
import '../widgets/student_form.dart';
import '../widgets/student_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List<Student> students = [];
  int? editingIndex;

  void addOrUpdateStudent(Student student) {

    setState(() {

      if (editingIndex == null) {
        students.add(student);
      } else {
        students[editingIndex!] = student;
        editingIndex = null;
      }

    });
  }

  void deleteStudent(int index) {
    setState(() {
      students.removeAt(index);
    });
  }

  void editStudent(int index) {
    setState(() {
      editingIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {

    Student? editingStudent;

    if (editingIndex != null && editingIndex! < students.length) {
      editingStudent = students[editingIndex!];
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Management"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            StudentForm(
              onSubmit: addOrUpdateStudent,
              editingStudent: editingStudent,
            ),

            const SizedBox(height: 20),

            Container(
              width: 600,
              padding: const EdgeInsets.all(10),

              child: students.isEmpty
                  ? const Text(
                      "No Students Added",
                      style: TextStyle(fontSize: 18),
                    )
                  : Column(
                      children: students.asMap().entries.map((entry) {

                        int index = entry.key;
                        Student student = entry.value;

                        return StudentListItem(
                          student: student,
                          onDelete: () => deleteStudent(index),
                          onEdit: () => editStudent(index),
                        );

                      }).toList(),
                    ),
            ),

            const SizedBox(height: 50),
            Text(
  "Total Students: ${students.length}",
  style: const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  ),
),
          ],
        ),
      ),
    );
  }
}