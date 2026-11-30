import 'package:ecommerece_app/Models/product_model.dart';
import 'package:ecommerece_app/Services/product_service.dart';
import 'package:flutter/material.dart';

class ProductProvider extends ChangeNotifier {
  ProductModel? productModel;
  Future getProductsProvider() async {
    productModel = await ProductService.getProducts();
    notifyListeners();
  }
}
