import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {

  final TextEditingController textEditingController;
  final TextInputType textInputType;
  final Color textColor;
  final IconData prefixIcon;
  final IconData? suffixIcon;
  final String? textError;
  final String hint;
  final bool obscureText;


  AppTextField({
    required this.textEditingController,
    this.textInputType = TextInputType.text,
    this.textColor = Colors.black,
    required this.prefixIcon,
    this.suffixIcon,
    this.textError,
    required this.hint,
    this.obscureText = false,
      });

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: textInputType,
      controller: textEditingController,
      style: TextStyle(color: textColor),
      obscureText: obscureText,
      decoration: InputDecoration(
        contentPadding: EdgeInsetsDirectional.zero,
        errorBorder: getBorder(borderColor: Colors.red),
        focusedErrorBorder: getBorder(borderColor: Colors.red.shade700),
        hintText: hint,
        hintMaxLines: 1,
        hintStyle: const TextStyle(
          color: Colors.grey,
          fontWeight: FontWeight.bold,
        ),
        prefixIcon: Icon(prefixIcon),
        suffixIcon: Icon(suffixIcon),

        enabled: true,
        disabledBorder: getBorder(borderColor: Colors.pink),
        enabledBorder: getBorder(borderColor: Colors.grey),
        focusedBorder: getBorder(borderColor: Colors.blue),
        errorText: textError,
      ),
    );
  }
  OutlineInputBorder getBorder({Color borderColor = Colors.grey}){
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(
        color: borderColor,
      ),
    );
  }
}
