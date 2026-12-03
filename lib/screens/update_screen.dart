import 'package:flutter/material.dart';
import 'package:projectwensday/providers/todo_provider.dart';
import 'package:provider/provider.dart';

class UpdateScreen extends StatelessWidget {
  UpdateScreen({super.key, required this.id, required this.oldtitle});
  final int id;
  final String oldtitle;

  @override
  Widget build(BuildContext context) {
    String newtitle = oldtitle;
    final objectprovider = context.read<TodoProvider>();
    return Container(
      padding: .all(30),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Text(
            "Update Task",
            style: TextStyle(fontWeight: .bold, fontSize: 25),
          ),
          SizedBox(height: 20),
          TextFormField(
            controller: TextEditingController(text: newtitle),
            textAlign: .center,
            onChanged: (value) {
              newtitle = value;
            },
          ),
          SizedBox(height: 10),
          TextButton(
            onPressed: () async {
              await objectprovider.updateTask(title: newtitle, todoId: id);
              Navigator.pop(context);
            },
            child: Text(
              "UpdateTask",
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
