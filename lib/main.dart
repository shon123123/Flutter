import 'package:flutter/material.dart';
import 'student_details_screen.dart';
void main() {
  runApp(MaterialApp(
    title:'Student Mark Calculation',
    initialRoute: '/',
    routes: {
      '/':(context)=> StudentDetailsScreen()
      // '/results':(context)=> StudentResultScreen()
    },
  ));
}
