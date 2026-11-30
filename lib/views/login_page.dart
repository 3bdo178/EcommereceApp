import 'package:ecommerece_app/Providers/auth_provider.dart';
import 'package:ecommerece_app/views/home_page.dart';
import 'package:ecommerece_app/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final GlobalKey<FormState> globalKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    AuthProvider provider = Provider.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Login", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(10.0),
          child: Form(
            key: globalKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Let's get you started",
                  style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 50),
                CustomTextFormField(
                  label: "Email",
                  prefixIcon: Icons.email,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Email is required!";
                    }
                    if (!value.contains('@')) {
                      return "Please enter a valid email";
                    }
                  },
                  controller: email,
                ),
                SizedBox(height: 25),
                CustomTextFormField(
                  label: "Password",
                  prefixIcon: Icons.lock,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Password is required";
                    }
                    if (value.length < 4) {
                      return "Password must be at least 4 characters";
                    }
                  },
                  controller: password,
                  obscure: true,
                  suffixIcon: Icons.remove_red_eye,
                ),
                const SizedBox(height: 50),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          await provider.loginProvider(
                            email: email.text,
                            password: password.text,
                          );
                          SharedPreferences preferences =
                              await SharedPreferences.getInstance();
                          String? token = preferences.getString("token");
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(provider.loginModel!.message),
                            ),
                          );
                          if (provider.loginModel!.status) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => HomePage(),
                              ),
                            );
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("Login", style: TextStyle(fontSize: 30)),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
