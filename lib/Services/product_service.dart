import 'package:dio/dio.dart';
import 'package:ecommerece_app/Models/product_model.dart';

class ProductService {
  static final Dio dio = Dio();
  static Future<ProductModel> getProducts() async {
    try {
      Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/products",
      );
      return ProductModel.fromJson(response.data);
    } on DioException catch (exception) {
      throw Exception(exception);
    } catch (exception) {
      throw Exception(exception);
    }
  }
}
