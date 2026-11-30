import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.label,
    required this.prefixIcon,
    this.suffixIcon,
    required this.validator,
    this.obscure = false,
    required this.controller
  });
  final String label;
  final IconData prefixIcon;
  final IconData? suffixIcon;
  final String? Function(String? value) validator;
  final bool obscure;
  final TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      decoration: InputDecoration(
        label: Text(label),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(25)),
        filled: true,
        prefixIcon: Icon(prefixIcon),
        suffixIcon: Icon(suffixIcon),
      ),
      controller: controller,
      obscureText: obscure,
    );
  }
}
