import 'package:flutter/material.dart';
import 'package:todo1/utils/my_button.dart';

class dialogBox extends StatelessWidget {
  final controller;
  VoidCallback onSave ;
  VoidCallback onCancel ;

 dialogBox({
    super.key,
    required this.controller,
    required this.onSave,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.lime[200],
      content: Container(
        height: 120,
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12)
                ),

                hintText: "Add a new task",
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const SizedBox(width: 8,
                  ),

              myButton(text: "save", onPressed:onSave),
              myButton(text: "cancel", onPressed:onCancel),

            ]
            ),
          ],
        ),
      ),
    );
  }
}
