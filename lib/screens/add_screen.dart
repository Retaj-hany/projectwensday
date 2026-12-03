import 'package:flutter/material.dart';
import 'package:projectwensday/providers/todo_provider.dart';
import 'package:provider/provider.dart';

class AddScreen extends StatelessWidget {
  AddScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String newtitle = "";
    final objectprovider = context.read<TodoProvider>();
    return Container(
      padding: .all(30),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Text("AddTask", style: TextStyle(fontWeight: .bold, fontSize: 25)),
          SizedBox(height: 20),
          TextFormField(
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Add title to TODO";
              }
              return null;
            },
            textAlign: .center,
            onChanged: (value) {
              newtitle = value;
            },
          ),
          SizedBox(height: 10),
          TextButton(
            onPressed: () async {
              await objectprovider.addTask(title: newtitle);
              Navigator.pop(context);
            },
            child: Text(
              "Add Task",
              style: TextStyle(fontWeight: .bold, color: Colors.white),
            ),
            style: TextButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 22, 47, 189),
            ),
          ),
        ],
      ),
    );
  }
}
