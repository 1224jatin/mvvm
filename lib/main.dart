import 'package:flutter/material.dart';
import 'package:mvvm_app/screens/taskListScreen.dart';
import 'package:mvvm_app/screens/taskadd_screen.dart';
import 'package:mvvm_app/view_models/taskview_model.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
      ChangeNotifierProvider(

        create: (BuildContext context) {
          TaskviewModel();
        },
        child: Tasklistscreen(),

      )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),

      ),
      home: Tasklistscreen(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("MVVM APP",style: TextStyle(fontSize: 15),),

        leading: Icon(Icons.ac_unit_outlined, size: 15,),

      ),
      body: Center(

        child: Column(

        ),
      ),

    );
  }
}
