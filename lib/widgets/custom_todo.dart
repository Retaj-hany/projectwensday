import 'package:flutter/material.dart';
import 'package:projectwensday/models/todo_model.dart';

class CustomTodo extends StatelessWidget {
  CustomTodo({
    super.key,
    required this.model,
    required this.onDelete,
    required this.onEdint,
  });
  final TodoModel model;
  final VoidCallback onEdint;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      shape: OutlineInputBorder(borderRadius: .circular(30)),
      child: ListTile(
        title: Text(model.title, style: TextStyle(fontWeight: .bold)),
        trailing: Row(
          mainAxisSize: .min,
          children: [
            IconButton(
              onPressed: onEdint,
              icon: Icon(
                Icons.edit,
                color: const Color.fromARGB(255, 227, 110, 149),
              ),
            ),
            SizedBox(width: 5),
            IconButton(
              onPressed: onDelete,
              icon: Icon(
                Icons.delete,
                color: const Color.fromARGB(255, 244, 6, 6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
