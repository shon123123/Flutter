import 'package:flutter/material.dart';
import 'student_data_model.dart';
class StudentDetailsScreen extends StatefulWidget {
  const StudentDetailsScreen({super.key});

  @override
  State<StudentDetailsScreen> createState() => _StudentDetailsScreenState();
}

class _StudentDetailsScreenState extends State<StudentDetailsScreen> {

//state
final _formKey = GlobalKey<FormState>();
final _nameController= TextEditingController();
final _regController= TextEditingController();
final _mark1Controller= TextEditingController();
final _mark2Controller= TextEditingController();
final _mark3Controller= TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Student Details Screen'), backgroundColor: Colors.amber),
      body: Container(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'Enter Your Name',
                    border: OutlineInputBorder()
                  ),
                  validator: (value){
                    if(value==null || value.isEmpty){
                      return 'Please enter your name';
                    }
                    return null;
                  }
                ),
                SizedBox(height: 20),
                
                TextFormField(
                  controller: _regController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Enter Your Registration Number',
                    border: OutlineInputBorder()
                  ),
                  validator: (value){
                    if(value==null || value.isEmpty){
                      return 'Please enter your registration number';
                    }
                    return null;
                  }
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: _mark1Controller,
                  decoration: InputDecoration(
                    labelText: 'Enter Mark for Subject 1',
                    border: OutlineInputBorder()
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value){
                    if(value==null || value.isEmpty){
                      return 'Please enter mark for subject 1';
                    }
                    return null;
                  }
                  
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:Colors.amber,
                    foregroundColor: Colors.black
                  ),
                  onPressed: (){
                    if(_formKey.currentState!.validate()){
                      // data model
                      final student=

                      //process data
                    }

                  },
                  child: Text('Submit')
              ]
            ),
          )),
      )
      ,
    );
  }
}