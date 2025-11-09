import 'package:flutter/material.dart';
import 'student_data_model.dart';

class StudentResultsScreen extends StatelessWidget {
  const StudentResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final student = ModalRoute.of(context)!.settings.arguments as Student;
    final totalmarks = student.mark1 + student.mark2;
    final avgmarks = (student.mark1 + student.mark2)/2;
    final message = (avgmarks > 80) ? "${student.name} has done well!" : "${student.name} needs to improve";
    return Scaffold(
      appBar: AppBar(
        title: Text("Student Results Screen"),
        backgroundColor: Colors.amberAccent,
        ),
      body: Container(
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(children: [
            Card(elevation: 4,
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text("Name"),
              subtitle: Text("${student.name}"),
            )
            ),
            Card(elevation: 4,
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text("Register Number"),
              subtitle: Text("${student.regno}"),
            )
            ),
            Card(elevation: 4,
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text("Marks in Subject 1"),
              subtitle: Text("${student.mark1}"),
            )
            ),
            Card(elevation: 4,
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text("Marks in Subject 2"),
              subtitle: Text("${student.mark2}"),
            )
            ),
            Card(elevation: 4,
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text("Total Marks"),
              subtitle: Text("${totalmarks}"),
            )
            ),
            Card(elevation: 4,
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text("Average Marks"),
              subtitle: Text("${avgmarks}"),
            )
            ),
            Card(elevation: 4,
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text("Feedback"),
              subtitle: Text(message),
            )
            )
            
          ],)

        )
        )
    );
  }
}