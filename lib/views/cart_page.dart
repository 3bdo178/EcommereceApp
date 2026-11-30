import 'package:ecommerece_app/Providers/cart_provider.dart';
import 'package:ecommerece_app/widgets/custom_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Cart!",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Consumer<CartProvider>(
        builder: (context, value, child) {
          if (value.getCartModel == null) {
            value.getCartProvider();
            return Center(child: CircularProgressIndicator());
          }
          return ListView.builder(
            itemBuilder: (context, index) {
              return CustomListTile(product: value.getCartModel!.data?[index]);
            },
            itemCount: value.getCartModel!.data?.length,
          );
        },
      ),
    );
  }
}
