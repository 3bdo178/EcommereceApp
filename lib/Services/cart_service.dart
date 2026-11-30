import 'package:dio/dio.dart';
import 'package:ecommerece_app/Models/cart_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartService {
  static Dio dio = Dio();
  static Future<CartModel> addToCart({required int id}) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/cart",
        data: {"ProductId": id, "Quantity": 1},
        options: Options(
          headers: {"Authorization": "Bearer ${prefs.getString("token")}"},
        ),
      );
      return CartModel.fromJson(response.data);
    } on DioException catch (exception) {
      throw Exception(exception);
    } catch (exception) {
      throw Exception();
    }
  }

  static Future<CartModel> getCart() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/cart",
        options: Options(
          headers: {"Authorization": "Bearer ${prefs.getString("token")}"},
        ),
      );
      return CartModel.fromJson(response.data);
    } on DioException catch (exception) {
      throw Exception(exception);
    } catch (exception) {
      throw Exception(exception);
    }
  }

  static Future<CartModel> updateQuantity({
    required int id,
    required int quantity,
  }) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      Response response = await dio.put(
        "https://e-shoppingapi.runasp.net/api/cart/$id",
        data: {"Quantity": quantity},
        options: Options(
          headers: {"Authorization": "Bearer ${prefs.getString("token")}"},
        ),
      );
      return CartModel.fromJson(response.data);
    } on DioException catch (exception) {
      throw Exception(exception);
    } catch (exception) {
      throw Exception(exception);
    }
  }

  static Future<CartModel> deleteCartItem({required int id}) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      Response response = await dio.delete(
        "https://e-shoppingapi.runasp.net/api/cart/$id",
        options: Options(
          headers: {"Authorization": "Bearer ${prefs.getString("token")}"},
        ),
      );
      return CartModel.fromJson(response.data);
    } on DioException catch (exception) {
      throw Exception(exception);
    } catch (exception) {
      throw Exception(exception);
    }
  }
}
