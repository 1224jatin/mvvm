import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mvvm_app/view_models/taskview_model.dart';
import 'package:provider/provider.dart';

class Tasklistscreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => _Tasklistscreen();
}
class _Tasklistscreen extends State<Tasklistscreen>{

  late final vm = Provider.of<TaskviewModel>(context);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
       title:  const Text(" Task list "),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(child:
            //builder
            ListView.builder( itemCount: vm.tasks.length,itemBuilder: (context,index){
              return Container(
                // card container

                height: 100, width: 400,
                child: Card(
                  color: Colors.blue,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                        // coloumn of tsk  descri. date
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [Row(
                          // TAsk name Row
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const Text("Task Name =  "),
                            Card(child:
                            Text(vm.tasks[index].taskTitle),
                            )
                          ],

                        ),
                          // Description row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text("Decription = "),
                              Card(child:
                              Text(vm.tasks[index].description),
                              )
                            ],

                          ),
                          // date row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text("Date = "),
                              Card(child:
                              Text(vm.tasks[index].date),
                              )
                            ],
                          )],
                      ),

                    ],

                  ),
                ),
              );
            }),
            ),
          ],
        )
      )
    );
  }

}