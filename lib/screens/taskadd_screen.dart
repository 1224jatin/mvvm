import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mvvm_app/view_models/taskview_model.dart';




import 'package:provider/provider.dart';class TaskaddScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _TaskaddScreen();

}
class _TaskaddScreen extends State<TaskaddScreen>{
   final _formkey = GlobalKey<FormState>();
   late final vm =    Provider.of<TaskviewModel>(context);
   TextEditingController taskController = TextEditingController();
   TextEditingController descriptionController = TextEditingController();
   TextEditingController dateController = TextEditingController();

   @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Form(child:
      Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextFormField(
              controller: taskController,
              decoration: InputDecoration(
                label: const Text(" Task "),
                hintText: " gym",
              ),
              maxLines: 3,
              validator: (value){
                if (taskController.text.isEmpty){
                  return " Enter a Task" ;
                }
              },

            ),
            TextFormField(
              controller: descriptionController,
              decoration: InputDecoration(
                label: const Text(" Description "),
                hintText: " anything......!",
              ),
              maxLines: 6,
              validator: (value){
                if (taskController.text.isEmpty){
                  if ( taskController.text.length >= 3){
                    return " 3-4 words minimum " ;
                  }
                }
              },
            ),
            TextFormField(
              controller: dateController,

              decoration: InputDecoration(
                label: const Text(" date "),
                hintText: " MM/DD/YYYY ",
              ),
              maxLines: 1,
              validator: (value){
                if (taskController.text.isEmpty){
                    return " 3-4 words minimum " ;
                }
              },
            ),
ElevatedButton(onPressed: (){

  setState(() {
    if(_formkey.currentState!.validate()){
      Provider.of<TaskviewModel>(context,listen: false)
          .addTask(taskController.text, descriptionController.text, dateController.text);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: const Text("done"),
      duration: Duration(seconds: 2),));

    }
  });
      }, child: const Text("submit"))

          ],
        ),
      )
      ),
    );
  }

}