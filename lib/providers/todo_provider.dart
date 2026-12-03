import 'package:flutter/material.dart';
import 'package:projectwensday/models/todo_model.dart';
import 'package:projectwensday/services/todo_service.dart';

class TodoProvider extends ChangeNotifier {
  TodoList? model;
  Future<void> getData() async {
    model = await TodoService.getdata();
    notifyListeners();
  }

  Future<void> addTask({required String title}) async {
    await TodoService.addTask(title: title);
    await getData();
  }

  Future<void> updateTask({required int todoId, required String title}) async {
    await TodoService.updateTask(todoId: todoId, title: title);
    await getData();
  }

  Future<void> deleteTask({required int todoId}) async {
    await TodoService.deleteTask(todoId: todoId);
    await getData();
  }
}
