import 'package:flutter/material.dart';
import 'student_data_model.dart';
class MarkDetailsScreen extends StatefulWidget {
  const MarkDetailsScreen({super.key});

  @override
  State<MarkDetailsScreen> createState() => _MarkDetailsScreenState();
}

class _MarkDetailsScreenState extends State<MarkDetailsScreen> {

  final _formkey = GlobalKey<FormState>();
  final _namecontroller = TextEditingController();
  final _regnocontroller = TextEditingController();
  final _mark1controller = TextEditingController();
  final _mark2controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    
     appBar: AppBar(title: Text("Student Mark Details"),
     backgroundColor: Colors.amberAccent),
     body: Container(
      padding: EdgeInsets.all(20),
      child:Form(
        key: _formkey,
        child: SingleChildScrollView(
        child:Column(children: [
          SizedBox(height: 20,),
          TextFormField(
            controller: _namecontroller,
            decoration: InputDecoration(
              labelText: "Enter your name:",
              border: OutlineInputBorder()
            ),
            validator: (value){
              if(value == null || value.isEmpty){
                return "Enter your name!";
              } else{
                return null;
              }
            }
            ,),
            SizedBox(height: 20,),
          TextFormField(
            controller: _regnocontroller,
            decoration: InputDecoration(
              labelText: "Enter your Register No:",
              border: OutlineInputBorder()
            ),
            validator: (value){
              if(value == null || value.isEmpty){
                return "Enter your Register No!";
              } else{
                return null;
              }
            }
            ,),
            SizedBox(height: 20,),
          TextFormField(
            controller: _mark1controller,
            decoration: InputDecoration(
              labelText: "Enter your Mark 1:",
              border: OutlineInputBorder()
            ),
            validator: (value){
              if(value == null || value.isEmpty){
                return "Enter your Mark 1!";
              } else{
                return null;
              }
            }
            ,),
            SizedBox(height: 20,),
          TextFormField(
            controller: _mark2controller,
            decoration: InputDecoration(
              labelText: "Enter your Mark 2:",
              border: OutlineInputBorder()
            ),
            validator: (value){
              if(value == null || value.isEmpty){
                return "Enter your Mark 2!";
              } else{
                return null;
              }
            }
            ,),
            SizedBox(height: 20,),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.purpleAccent),
              onPressed: (){
              if(_formkey.currentState!.validate()){
                final student = Student(
                  name: _namecontroller.text,
                  regno: _regnocontroller.text,
                  mark1: double.parse(_mark1controller.text),
                  mark2: double.parse(_mark2controller.text),
                );

                Navigator.pushNamed(
                  context,
                  '/results',
                  arguments: student
                );
                
              }
            }, child: Text("Submit Order"))
        ],)

      ),)
     )
     );

     
    
  }
}