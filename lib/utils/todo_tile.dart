import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class toDoTile extends StatelessWidget {
  final String taskName;
  final  bool taskCompleated;
  Function(bool?)? onChanged;
  Function (BuildContext)?deleteFunction;

  toDoTile({
    super.key,
    required this.taskName,
    required this.taskCompleated,
    required this.onChanged,
    required this.deleteFunction,

  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 25.0, right: 25.0, top: 20.0,bottom: 20.0),
      child: Slidable(
        endActionPane: ActionPane(
            motion: StretchMotion(),
            children: [SlidableAction(
                onPressed: deleteFunction,
              icon: Icons.delete,
              backgroundColor: Colors.red,
           borderRadius: BorderRadius.circular(14),
            )
              
            ],


      ),

      child: Container(
        padding: EdgeInsets.all(25),
        decoration: BoxDecoration(
            color: Colors.lime[200],
             borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Checkbox(
                value: taskCompleated,
                onChanged: onChanged,
              activeColor: Colors.black,
            ),
            Text(
                taskName,
              style: TextStyle(decoration: taskCompleated?
              TextDecoration.lineThrough :TextDecoration.none
              ) ,
            ),
          ],
        ),
      ),
      )
    );
  }

}
