import 'package:flutter/material.dart';
import 'package:flutter_application_13/models/auth_model.dart';
import 'package:flutter_application_13/service/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? acc;
  Future<void> Login({required String email, required String password}) async {
    acc = await AuthService.Login(email: email, password: password);
    notifyListeners();
  }

  Future<void> SignUp({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    acc = await AuthService.SignUp(
      name: name,
      email: email,
      password: password,
      phone: phone,
    );
    notifyListeners();
  }
}
