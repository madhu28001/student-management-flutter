import 'package:flutter/material.dart';
import '../models/student.dart';

class StudentListItem extends StatelessWidget {

  final Student student;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const StudentListItem({
    super.key,
    required this.student,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 4,

      child: Padding(
        padding: const EdgeInsets.all(15),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              children: [
                const CircleAvatar(
                  child: Icon(Icons.person),
                ),  
                const SizedBox(width: 10),

                Text(
                  "${student.firstName} ${student.middleName} ${student.lastName}",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Text("Age: ${student.age}"),
            Text("Blood Group: ${student.bloodGroup}"),
            Text("Address: ${student.address}"),
            Text("Email: ${student.email}"),
            Text("Phone: ${student.phone}"),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [

                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blue),
                  onPressed: onEdit,
                ),

                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: onDelete,
                ),

              ],
            )

          ],
        ),
      ),
    );
  }
}