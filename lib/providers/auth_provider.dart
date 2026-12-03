import 'package:flutter/material.dart';
import 'package:projectwensday/models/auth_model.dart';
import 'package:projectwensday/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? model;

  Future<bool> SignUp({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    final temp = await AuthService.SignUp(
      name: name,
      email: email,
      password: password,
      phone: phone,
    );
    model = temp;
    return temp.status;
  }

  Future<bool> Login({required String email, required String password}) async {
    final temp = await AuthService.Login(email: email, password: password);
    model = temp;
    return temp.status;
  }
}
