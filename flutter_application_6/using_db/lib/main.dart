import 'package:flutter/material.dart';
import 'student.dart';

import 'database_helper.dart';
// Assuming you have these files setup from previous steps
// import 'database_helper.dart'; 
// import 'student.dart';

void main() {
  runApp(const MaterialApp(
    home: StudentsApp(),
  ));
}

class StudentsApp extends StatefulWidget {
  const StudentsApp({super.key});

  @override
  State<StudentsApp> createState() => _StudentsAppState();
}

class _StudentsAppState extends State<StudentsApp> {
  //state variables
  final _formKey = GlobalKey<FormState>();
  final _namecontroller = TextEditingController();
  final _regnocontroller = TextEditingController();
  final _cgpacontroller = TextEditingController();
  List<Student> _students = [];

  void _showAllStudents() async {
  final students = await DatabaseHelper.instance.readAllStudents();
  setState(() {
    _students = students;
  });
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Students Info Mgmt"),
        backgroundColor: Colors.amber, // Color implied from screenshot (yellow/amber)
      ),
      body: Form(
        key: _formKey,
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // --- Name Text Field ---
              TextFormField(
                controller: _namecontroller,
                decoration: const InputDecoration(
                  labelText: "Enter Student Name",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Student Name!";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),

              // --- Regno Text Field ---
              TextFormField(
                controller: _regnocontroller,
                decoration: const InputDecoration(
                  labelText: "Enter Student Regno",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Student Regno!";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),

              // --- CGPA Text Field ---
              TextFormField(
                controller: _cgpacontroller,
                decoration: const InputDecoration(
                  labelText: "Enter Student CGPA",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Student CGPA!";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),

              // --- Save Button ---
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                ),
                onPressed: () async {
                if(_formKey.currentState!.validate()){
                  String name = _namecontroller.text;
                  String regno = _regnocontroller.text;
                  double cgpa = double.parse(_cgpacontroller.text);

                  Student student = Student(name:name, regno:regno, cgpa:cgpa);
                  await DatabaseHelper.instance.insertStudent(student);

                  ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Student Details Saved")),
                  );

                _showAllStudents();
                }
                },
                child: const Text("Save Details"),
                
              ),
              Expanded(
  child: ListView.builder(
    itemCount: _students.length,
    itemBuilder: (context, index) {
      final student = _students[index];
      return ListTile(
        leading: CircleAvatar(
          child: Text(student.name[0]),
        ), 
        title: Text(student.name),
        subtitle: Text('Regno: ${student.regno}, CGPA: ${student.cgpa}'),
      ); 
    },
  ), 
) 
            ],
          ),
        ), // Container
      ), // Form
    ); // Scaffold
  }
}