import 'package:ecommerece_app/Providers/cart_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomListTile extends StatelessWidget {
  CustomListTile({super.key, required this.product});
  dynamic product;
  @override
  Widget build(BuildContext context) {
    CartProvider cartProvider = Provider.of(context);
    return Card(
      elevation: 3,
      child: ListTile(
        leading: Image.network(product["image"]),
        title: Text("${product["productName"]}"),
        subtitle: Text("${product["price"]}"),
        trailing: SizedBox(
          width: 150,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: IconButton(
                  onPressed: () async {
                    ++product["quantity"];
                    await cartProvider.updateQuantityProvider(
                      id: product["id"],
                      quantity: product["quantity"],
                    );
                  },
                  icon: Icon(Icons.add),
                ),
              ),
              Text("${product["quantity"]}", style: TextStyle(fontSize: 20)),
              Expanded(
                child: IconButton(
                  onPressed: () async {
                    if (product["quantity"] > 1) {
                      --product["quantity"];
                      await cartProvider.updateQuantityProvider(
                        id: product["id"],
                        quantity: product["quantity"],
                      );
                    }
                  },
                  icon: Icon(Icons.remove),
                ),
              ),
              Expanded(
                child: IconButton(
                  onPressed: () async {
                    await cartProvider.deleteCartItemProvider(
                      id: product["id"],
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(cartProvider.deleteCartModel!.message),
                      ),
                    );
                  },
                  icon: Icon(Icons.delete, color: Colors.red),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
