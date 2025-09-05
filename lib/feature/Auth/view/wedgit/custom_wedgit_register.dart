import 'package:flutter/material.dart';

class CustomWidgetTextForm extends StatelessWidget {
  const CustomWidgetTextForm({
    super.key,
    required this.validator,
    required this.controller,
    required this.label,
    required this.hintText,
    required this.prefixIcon, required this.keyboardType,
  });

  final String? Function(String?)? validator;
  final TextEditingController controller;
  final IconData prefixIcon;

  final String label;
  final String hintText;
 final TextInputType keyboardType;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
      child: TextFormField(
        keyboardType:keyboardType,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        validator: validator,

        controller: controller,

        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 10),
          label: Text(label , ),
          hintText: hintText,
          prefixIcon: Icon(prefixIcon),
          suffix: IconButton(
            onPressed: () {
              controller.clear();
            },
            icon: Icon(Icons.clear),
          ),

          focusedBorder:OutlineInputBorder(
            borderSide: BorderSide(color: Colors.blue),
            borderRadius: BorderRadius.circular(20),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.black),
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }
}