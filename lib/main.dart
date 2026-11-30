import 'package:ecommerece_app/Providers/auth_provider.dart';
import 'package:ecommerece_app/Providers/cart_provider.dart';
import 'package:ecommerece_app/Providers/product_provider.dart';
import 'package:ecommerece_app/views/home_page.dart';
import 'package:ecommerece_app/views/login_page.dart';
import 'package:ecommerece_app/views/sign_up_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => ProductProvider()),
        ChangeNotifierProvider(create: (context) => CartProvider(),)
      ],
      child: MaterialApp(debugShowCheckedModeBanner: false, home: LoginPage()),
    );
  }
}
