import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomWedgitTextForm extends StatelessWidget {
   CustomWedgitTextForm({super.key,required this.validator,required this.hintText,required this.labelText, required this.Data, required this.obscureText, required this.controller, required IconData prefixIcon, required String label});
   String? Function(String?)? validator;
   String hintText;
   String labelText;
   final IconData Data;
   final bool obscureText;
   final TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        controller: controller,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        obscureText: obscureText,
        validator: validator,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          hintText: hintText,
          labelText: labelText,
          prefixIcon: Icon(Data),
          // prefix: Icon(Icons.email),
          suffixIcon: Icon(Data),
      ),

    ),
    );
  }
}
