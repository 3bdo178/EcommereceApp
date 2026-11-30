import 'package:dio/dio.dart';
import 'package:ecommerece_app/Models/auth_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static Dio dio = Dio(
  );
  static Future<AuthModel> signUp({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) async {
    try {
      Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/register",
        data: {
          "Email": email,
          "password": password,
          "name": name,
          "phone": phone,
        },
      );
      return AuthModel.fromJson(response.data);
    } on DioException catch (exception) {
      throw Exception(exception);
    } catch (exception) {
      throw Exception();
    }
  }

  static Future<AuthModel> login({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/login",
        data: {"Email": email, "password": password},
      );
      SharedPreferences prefs = await SharedPreferences.getInstance();
      if (response.data["status"]) {
        prefs.setString("token", response.data["data"]["token"]);
      }
      return AuthModel.fromJson(response.data);
    } on DioException catch (exception) {
      throw Exception(exception);
    } catch (exception) {
      throw Exception(exception);
    }
  }
}
