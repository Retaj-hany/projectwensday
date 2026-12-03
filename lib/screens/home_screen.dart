import 'package:flutter/material.dart';
import 'package:projectwensday/providers/todo_provider.dart';
import 'package:projectwensday/screens/add_screen.dart';
import 'package:projectwensday/screens/update_screen.dart';
import 'package:projectwensday/widgets/custom_todo.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: .centerFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) => AddScreen(),
          );
        },
        backgroundColor: const Color.fromARGB(255, 231, 177, 195),
        shape: RoundedRectangleBorder(borderRadius: .circular(30)),
        child: Icon(Icons.add, color: Colors.black),
      ),

      body: Column(
        crossAxisAlignment: .center,
        children: [
          Row(
            children: [
              Icon(Icons.playlist_add_check, size: 28, color: Colors.black),
              SizedBox(width: 6),
              Text(
                "ToDayDo",
                style: TextStyle(fontWeight: .bold, fontSize: 30),
              ),
            ],
          ),
          Consumer<TodoProvider>(
            builder: (context, value, child) {
              return IconButton(
                onPressed: () {
                  value.getData();
                },
                icon: Icon(Icons.refresh),
              );
            },
          ),
          Consumer<TodoProvider>(
            builder: (context, value, child) {
              final total = value.model?.todoss.length ?? 0;
              return Text(
                "$total Task",
                style: TextStyle(color: Colors.black, fontSize: 18),
              );
            },
          ),
          SizedBox(height: 20),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: .circular(20),
              ),
              child: Consumer<TodoProvider>(
                builder: (context, value, child) {
                  final data = value.model?.todoss;
                  if (data == null) {
                    value.getData();
                    return Center(child: CircularProgressIndicator());
                  } else {
                    return ListView.builder(
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        return CustomTodo(
                          model: data[index],
                          onDelete: () {
                            value.deleteTask(todoId: data[index].id);
                          },
                          onEdint: () {
                            showModalBottomSheet(
                              context: context,
                              builder: (context) {
                                return UpdateScreen(
                                  id: data[index].id,
                                  oldtitle: data[index].title,
                                );
                              },
                            );
                          },
                        );
                      },
                    );
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
