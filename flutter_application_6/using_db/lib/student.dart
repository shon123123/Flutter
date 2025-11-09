
class Student {
  int? id;
  String name;
  String regno;
  double cgpa;

  Student({
    this.id,
    required this.name,
    required this.regno,
    required this.cgpa
  });

  factory Student.fromRow(Map<String, dynamic> row){
  return Student(
    id: row['id'],
    name: row['name'],
    regno: row['regno'],
    cgpa: row['cgpa']
  );
}


}

