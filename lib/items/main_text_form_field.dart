import 'package:flutter/material.dart';

class MainTextFormField extends StatelessWidget {
  const MainTextFormField({
    super.key,
    required this.controller, required this.title,
  });

  final TextEditingController controller;
  final String title;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      style: TextStyle(color: Color(0xffF0E3CA)),
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(vertical: 10.0,horizontal: 10),
        filled: true,
        hintText: title,
        hintStyle: TextStyle(color: Color(0xffF0E3CA)),
        fillColor: Color(0xff1F1E1B),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Color(0xffA35709))
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Color(0xffA35709))
        ),
      ),
    );
  }
}
