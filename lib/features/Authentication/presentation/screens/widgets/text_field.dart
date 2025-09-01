import 'package:flutter/material.dart';
//import 'package:flutter/widgets.dart';

// ignore: must_be_immutable
class CustomTextField extends StatelessWidget {
  CustomTextField({
    super.key,
    required this.hint,
    required this.labeltextt,
    required this.obscure,
    this.icon,
    this.onchange,
    required this.controller,
  });
  String labeltextt;
  bool obscure;
  String hint;
  IconData? icon;
  TextEditingController controller = TextEditingController();
  Function(String)? onchange;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: (data) {
        if (data!.isEmpty) {
          return 'field is required';
        }
        controller.clear();
      },
      onChanged: onchange,
      obscureText: obscure,
      obscuringCharacter: '*',
      cursorColor: Colors.black,
      // ignore: deprecated_member_use
      style: TextStyle(color: Colors.black),
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(30),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(30),
        ),
        labelText: labeltextt,
        // ignore: deprecated_member_use
        labelStyle: TextStyle(color: Colors.black.withOpacity(0.9)),
        hintText: hint,
        filled: true,
        floatingLabelBehavior: FloatingLabelBehavior.never,
        fillColor: Colors.white.withOpacity(0.25),
      ),
    );
  }
}
//Icon(Icons.password)