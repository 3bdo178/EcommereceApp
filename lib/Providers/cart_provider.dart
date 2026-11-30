import 'package:ecommerece_app/Models/cart_model.dart';
import 'package:ecommerece_app/Services/cart_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  CartModel? addCartModel;
  CartModel? getCartModel;
  CartModel? updateQuantityModel;
  CartModel? deleteCartModel;
  Future<void> addToCartProvider({required int id}) async {
    addCartModel = await CartService.addToCart(id: id);
    getCartProvider();
  }

  Future<void> getCartProvider() async {
    getCartModel = await CartService.getCart();
    notifyListeners();
  }

  Future<void> updateQuantityProvider({
    required int id,
    required int quantity,
  }) async {
    updateQuantityModel = await CartService.updateQuantity(
      id: id,
      quantity: quantity,
    );
    getCartProvider();
  }

  Future<void> deleteCartItemProvider({required int id}) async {
    deleteCartModel = await CartService.deleteCartItem(id: id);
    getCartProvider();
  }
}
