import 'package:flutter/material.dart';
import 'mark_details_screen.dart';
import 'student_results_screen.dart';
void main() {
  runApp(MaterialApp(
    title: "Student's Marks Calculator",
    initialRoute: '/',
    routes: {
      '/': (context) => MarkDetailsScreen(),
      '/results': (context) => StudentResultsScreen()
}

  ));

}

