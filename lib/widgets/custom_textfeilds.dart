import 'package:flutter/material.dart';

class CustomTextfeilds extends StatelessWidget {
  CustomTextfeilds({
    super.key,
    required this.controller,
    required this.prefixIcon,
    required this.text,
    this.sufixIcon,
  });
  final TextEditingController controller;
  final IconData prefixIcon;
  final IconData? sufixIcon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      height: 75,
      child: TextFormField(
        controller: controller,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Please enter $text";
          } else if (text == "Email" && !value.contains("@gmail.com")) {
            return "Enter valid email";
          } else if (text == "Password" && value.length < 8) {
            return "Password at least 8 characters";
          }
        },
        decoration: InputDecoration(
          prefixIcon: Icon(prefixIcon),
          labelText: text,
          border: OutlineInputBorder(borderRadius: .circular(30)),
        ),
      ),
    );
  }
}
