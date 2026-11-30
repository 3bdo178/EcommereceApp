import 'package:ecommerece_app/Models/auth_model.dart';
import 'package:ecommerece_app/Services/auth_service.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? signUpModel;
  AuthModel? loginModel;
  Future signUpProvider({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) async {
    signUpModel = await AuthService.signUp(
      email: email,
      password: password,
      name: name,
      phone: phone,
    );
  }

  Future loginProvider({
    required String email,
    required String password,
  }) async {
    loginModel = await AuthService.login(email: email, password: password);
  }
}
