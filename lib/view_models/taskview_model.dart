import 'package:flutter/cupertino.dart';
import 'package:mvvm_app/models/task_model.dart';

class TaskviewModel extends ChangeNotifier {
  List<Task>tasks =[];
  void addTask ( String taskTitle , String desciption , String date ) {

    tasks.add(
        Task(taskTitle: taskTitle  ,
            date: date,
            description: desciption )
    );
    notifyListeners();
    /*display

     */

}


}
