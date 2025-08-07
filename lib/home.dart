import 'package:flutter/material.dart';
import 'package:todo_app/models/todo.dart';
import 'package:todo_app/utils/dailogBox.dart';
import 'package:todo_app/utils/todoitems.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

// text controller
final _controller=TextEditingController(

);

class _HomeState extends State<Home> {
  List<Todo> list = [
    Todo(title: "Make Your Day", isTaskCompleted: false),
    Todo(title: "Do Your Work", isTaskCompleted: false),
    Todo(title: "Make Your Day", isTaskCompleted: false),
    Todo(title: "Do your Work", isTaskCompleted: false),
  ];

//   check box tapped
  void checkBoxChanged(bool? value, int index) {
    setState(() {
      list[index].isTaskCompleted = !list[index].isTaskCompleted;
    });
  }

  // save button
  void saveNewTask(){
    setState(() {
      list.add(Todo(title: _controller.text, isTaskCompleted: false));
      _controller.clear();
    });
    Navigator.of(context).pop();
  }

  // create new task
  void createNewItem() {
    showDialog(
        context: context,
        builder: (context) {
          return DailogBox(
            controller: _controller,
            onSave: saveNewTask,
            onCancel: ()=>Navigator.of(context).pop() ,
          );
        });
  }
  
  // delete task
  void deleteTask(int index){
 setState(() {
   list.removeAt(index);
 });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      floatingActionButton: FloatingActionButton(
        onPressed: createNewItem,
          backgroundColor: Colors.yellow,
        child: const Icon(Icons.add),
      ),
      backgroundColor: Colors.yellow[200],
      body: ListView.builder(
          itemCount: list.length,
          itemBuilder: (BuildContext context, int index) {
            return TodoItem(
              todo: list[index],
              isTaskCompleted: list[index].isTaskCompleted,
              onChanged: (value) => checkBoxChanged(value, index),
              deleteFunction: (context)=>deleteTask(index),
            );
          }),
    );
  }
}
