import 'package:ecommerece_app/Providers/auth_provider.dart';
import 'package:ecommerece_app/views/login_page.dart';
import 'package:ecommerece_app/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignUpPage extends StatelessWidget {
  SignUpPage({super.key});
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController name = TextEditingController();
  final TextEditingController phone = TextEditingController();

  final GlobalKey<FormState> globalKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    AuthProvider provider = Provider.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Sign Up", style: TextStyle(fontWeight: FontWeight.bold)),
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
                SizedBox(height: 25),
                CustomTextFormField(
                  label: "Name",
                  prefixIcon: Icons.person,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Name is required";
                    }
                  },
                  controller: name,
                ),
                SizedBox(height: 25),
                CustomTextFormField(
                  label: "Phone",
                  prefixIcon: Icons.phone,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Phone is required";
                    }
                  },
                  controller: phone,
                ),
                const SizedBox(height: 50),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          if (globalKey.currentState!.validate()) {
                            await provider.signUpProvider(
                              email: email.text,
                              password: password.text,
                              phone: phone.text,
                              name: name.text,
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(provider.signUpModel!.message),
                              ),
                            );
                            if (provider.signUpModel!.status) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginPage(),
                                ),
                              );
                            }
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            "Sign Up",
                            style: TextStyle(fontSize: 30),
                          ),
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
