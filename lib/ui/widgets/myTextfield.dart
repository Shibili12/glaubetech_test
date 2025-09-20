import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyTextfieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  Function? onpressed;
  String? Function(String?)? validator;

  MyTextfieldWidget(
      {super.key,
      required this.controller,
      required this.hint,
      this.onpressed,
      this.validator});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 1,
      borderRadius: BorderRadius.circular(9),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(9),
              borderSide: BorderSide.none),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(9),
              borderSide: BorderSide.none),
          disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(9),
              borderSide: BorderSide.none),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(9),
              borderSide: BorderSide.none),
          hintText: hint,
          hintStyle:
              GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w300),
        ),
        validator: validator,
      ),
    );
  }
}
