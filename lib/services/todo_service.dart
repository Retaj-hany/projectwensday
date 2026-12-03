import 'package:dio/dio.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:projectwensday/models/todo_model.dart';

class TodoService {
  static Dio dio = Dio();
  static Future<TodoList> getdata() async {
    try {
      Response response = await dio.get(
        "https://mytodoapi.runasp.net/api/TodoItems/",
      );
      return TodoList.fromjson(response.data);
    } on DioException catch (ex) {
      throw Exception(ex.message);
    } catch (ex) {
      throw Exception("Another Exception: ${ex.toString()}");
    }
  }

  static Future<void> addTask({required String title}) async {
    try {
      await dio.post(
        "https://mytodoapi.runasp.net/api/TodoItems/",
        data: {"title": title},
      );
    } on DioException catch (ex) {
      throw Exception(ex.message);
    } catch (ex) {
      throw Exception("Another Exception: ${ex.toString()}");
    }
  }

  static Future<void> updateTask({required int todoId,required String title}) async {
    try {
      await dio.put(
        "https://mytodoapi.runasp.net/api/TodoItems/$todoId",
        data: {"title": title},
      );
    } on DioException catch (ex) {
      throw Exception(ex.message);
    } catch (ex) {
      throw Exception("Another Exception: ${ex.toString()}");
    }
  }

   static Future<void> deleteTask({required int todoId}) async {
    try {
      await dio.delete(
        "https://mytodoapi.runasp.net/api/TodoItems/$todoId");
    } on DioException catch (ex) {
      throw Exception(ex.message);
    } catch (ex) {
      throw Exception("Another Exception: ${ex.toString()}");
    }
  }
}
