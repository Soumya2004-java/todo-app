import 'package:flutter/material.dart';
import 'package:todo1/utils/todo_tile.dart';

import '../utils/dialog_box.dart';

class HomePage extends StatefulWidget {


  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final _controller = TextEditingController();

  List toDoList = [
    ["Make Tutorial ", false],
    ["Do exercise ", false],
    ["Studies ", false],
    ["GYM ", false],
  ];

  void checkBoxChanged(bool? value, int index) {
    setState(() {
      toDoList[index][1] = !toDoList[index][1];
    });
  }
  void saveNewTask(){
    setState(() {
      toDoList.add([_controller.text,false]);
      _controller.clear();

    });
    Navigator.of(context).pop();
  }

  void createNewTask (){
    showDialog(
        context: context,
        builder: (context){
          return dialogBox(
            controller:_controller, onSave: saveNewTask, onCancel: () => Navigator.of(context).pop(),

          );
        }
    );
  }
  void deleteTask(int index){
    setState(() {
      toDoList.removeAt(index);
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[100],
      appBar: AppBar(
      leading: Icon(Icons.menu),
        backgroundColor: Colors.lime[200],
        title: Text("TO DO"),
        elevation: 0,


      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.lime[300],
          onPressed: createNewTask,
      child: Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: toDoList.length,
        itemBuilder: (context, index) {
          return toDoTile(
            deleteFunction: (context)=> deleteTask(index),
            taskName: toDoList[index][0],
            taskCompleated: toDoList[index][1],
            onChanged: (value) => checkBoxChanged(value, index),
          );
        },
      ),
    );
  }
}
