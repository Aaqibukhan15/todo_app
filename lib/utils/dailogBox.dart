import 'package:flutter/material.dart';
import 'package:todo_app/utils/myButton.dart';

class DailogBox extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSave;
  final VoidCallback onCancel;

  DailogBox({
    Key? key,
    required this.controller,
    required this.onSave,
    required this.onCancel,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        backgroundColor: Colors.yellow[400],
        content: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            height: 120,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Add a new task",
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    MyButton(title: "Save", onPressed: () {
                      // Check if the text field is empty before saving
                      if (controller.text.trim().isNotEmpty) {
                        onSave();
                      } else {
                        // You can show an error message or handle it as per your requirement
                        print("Task cannot be empty!");
                      }
                    }),
                    const SizedBox(
                      width: 8,
                    ),
                    MyButton(title: "Cancel", onPressed: onCancel),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
