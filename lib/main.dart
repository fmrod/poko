import 'package:flutter/material.dart';
//import 'package:poko/screens/activity_list_record.dart';
import 'package:poko/screens/login.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Poko Asistente Virtual',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: LoginScreen(),
      //home: NoteList(),
    );
  }
}
