import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'student.dart';

class DatabaseHelper {
  // create database instances
  static Database? _database;
  static DatabaseHelper instance = DatabaseHelper._privateConstructor();
  DatabaseHelper._privateConstructor();

  Future<Database> get database async {
    if (_database != null) return _database!;

//create database
Directory dir = await getApplicationDocumentsDirectory();
String path = join(dir.path, "students.db");
_database = await openDatabase(
  path,
  version: 1,
  onCreate: (db, version) async {
    String sql = "CREATE TABLE students(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, regno TEXT, cgpa REAL)";
    await db.execute(sql);
  },
);
return _database!;
  }
  //insert student record
Future<int> insertStudent(Student student) async {
  Database db = await instance.database;
  //tablename, map object
  return await db.insert('students', {'name': student.name, 'regno': student.regno, 'cgpa': student.cgpa});
}

//fetch or read all students
Future<List<Student>> readAllStudents() async {
  Database db = await instance.database;
  final records = await db.query("students"); // /table name=students
  return records.map((record)=>Student.fromRow(record)).toList();
}

}