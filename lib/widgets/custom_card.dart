import 'package:ecommerece_app/Providers/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomCard extends StatelessWidget {
  CustomCard({super.key, required this.product});
  dynamic product;
  @override
  Widget build(BuildContext context) {
    CartProvider cartProvider = Provider.of(context);
    return Card(
      elevation: 3,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Flexible(child: Image.network(product["image"])),
          const SizedBox(height: 25),
          Flexible(
            child: Text(
              product["name"],
              style: TextStyle(fontSize: 30, color: Colors.black),
            ),
          ),
          SizedBox(height: 20),
          Flexible(
            child: Text(
              product["description"],
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(height: 30),
          Flexible(child: Text("\$${product["price"]}")),
          SizedBox(height: 20),
          Flexible(
            child: ElevatedButton(
              onPressed: () async {
                await cartProvider.addToCartProvider(id: product["id"]);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(cartProvider.addCartModel!.message)),
                );
              },
              child: Text("Add To Card"),
            ),
          ),
        ],
      ),
    );
  }
}
