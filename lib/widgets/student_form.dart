import 'package:flutter/material.dart';
import '../models/student.dart';

class StudentForm extends StatefulWidget {

  final Function(Student) onSubmit;
  final Student? editingStudent;

  const StudentForm({
    super.key,
    required this.onSubmit,
    this.editingStudent,
  });

  @override
  State<StudentForm> createState() => _StudentFormState();
}

class _StudentFormState extends State<StudentForm> {

  final _formKey = GlobalKey<FormState>();

  final firstName = TextEditingController();
  final middleName = TextEditingController();
  final lastName = TextEditingController();
  final age = TextEditingController();
  final blood = TextEditingController();
  final address = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();

  bool isEditing = false;

  final nameRegex = RegExp(r'^[a-zA-Z ]+$');

  @override
  void didUpdateWidget(covariant StudentForm oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.editingStudent != null) {

      setState(() {
        isEditing = true;
      });

      firstName.text = widget.editingStudent!.firstName;
      middleName.text = widget.editingStudent!.middleName;
      lastName.text = widget.editingStudent!.lastName;
      age.text = widget.editingStudent!.age.toString();
      blood.text = widget.editingStudent!.bloodGroup;
      address.text = widget.editingStudent!.address;
      email.text = widget.editingStudent!.email;
      phone.text = widget.editingStudent!.phone;
    }
  }

  void submit() {

    if (_formKey.currentState!.validate()) {

      Student student = Student(
        firstName: firstName.text,
        middleName: middleName.text,
        lastName: lastName.text,
        age: int.parse(age.text),
        bloodGroup: blood.text,
        address: address.text,
        email: email.text,
        phone: phone.text,
      );

      widget.onSubmit(student);

      _formKey.currentState!.reset();

      firstName.clear();
      middleName.clear();
      lastName.clear();
      age.clear();
      blood.clear();
      address.clear();
      email.clear();
      phone.clear();

      setState(() {
        isEditing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Center(
      child: Container(
        width: 500,
        child: Card(
          elevation: 6,
          margin: const EdgeInsets.all(15),

          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Form(
              key: _formKey,

              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  Text(
                    isEditing
                        ? "Editing Student - Update Details"
                        : "Add New Student",
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold
                    ),
                  ),

                  const SizedBox(height: 20),

                  TextFormField(
                    controller: firstName,
                    decoration: const InputDecoration(labelText: "First Name"),
                    validator: (value) {

                      if (value!.isEmpty) return "Enter First Name";

                      if (!nameRegex.hasMatch(value)) {
                        return "Only letters allowed";
                      }

                      return null;
                    },
                  ),

                  TextFormField(
                    controller: middleName,
                    decoration: const InputDecoration(labelText: "Middle Name"),
                    validator: (value) {

                      if (value!.isNotEmpty && !nameRegex.hasMatch(value)) {
                        return "Only letters allowed";
                      }

                      return null;
                    },
                  ),

                  TextFormField(
                    controller: lastName,
                    decoration: const InputDecoration(labelText: "Last Name"),
                    validator: (value) {

                      if (value!.isEmpty) return "Enter Last Name";

                      if (!nameRegex.hasMatch(value)) {
                        return "Only letters allowed";
                      }

                      return null;
                    },
                  ),

                  TextFormField(
                    controller: age,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: "Age"),
                    validator: (value) {

                      if (value!.isEmpty) return "Enter Age";

                      int a = int.parse(value);

                      if (a < 1 || a > 100) {
                        return "Enter valid age (1-100)";
                      }

                      return null;
                    },
                  ),

                  TextFormField(
                    controller: blood,
                    decoration: const InputDecoration(labelText: "Blood Group"),
                  ),

                  TextFormField(
                    controller: address,
                    decoration: const InputDecoration(labelText: "Address"),
                  ),

                  TextFormField(
                    controller: email,
                    decoration: const InputDecoration(labelText: "Email"),
                    validator: (value) {

                      if (!value!.contains("@")) {
                        return "Enter valid email";
                      }

                      return null;
                    },
                  ),

                  TextFormField(
                    controller: phone,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(labelText: "Phone"),
                    validator: (value) {

                      if (value!.length != 10) {
                        return "Phone must be 10 digits";
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: submit,
                    child: Text(
                        isEditing
                            ? "Update Student"
                            : "Add Student"
                    ),
                  )

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}