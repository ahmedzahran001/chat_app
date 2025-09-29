import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomTextField extends StatelessWidget {
  CustomTextField(
      {super.key, this.hintText, this.onChanged, this.obscureText = false});
  final String? hintText;
  final Function(String)? onChanged;
  bool? obscureText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscureText!,
      validator: (data) {
        if (data!.isEmpty) {
          return 'field is required';
        }
        return null;
      },
      onChanged: onChanged,
      style: const TextStyle(
        color: Color(0xFF99968F), // تغيير لون النص إلى الأبيض
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFF27241A),
        hintText: hintText,
        hintStyle: const TextStyle(
          height: 1,
          color: Color(0xFF99968F),
          // fontWeight: FontWeight.bold,
          fontSize: 15,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            width: 2,
            // color: const Color(0xFFFFB800),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            width: 2,
            // color: const Color(0xFF7F7C76), // تغيير لون البوردر أثناء الكتابة إلى الأسود
          ),
        ),
        border: OutlineInputBorder(
          borderSide: const BorderSide(
              // color: Colors.white,
              ),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
