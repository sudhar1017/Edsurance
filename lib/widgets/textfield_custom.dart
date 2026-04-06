import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme_colors/colors.dart';

class TextFieldCustom extends StatelessWidget {
  final String text;
  final TextInputType? type;
  final TextEditingController controller;
  final bool? obscureText;
  final String? Function(String?)? validator;
  final VoidCallback? onPressed;
  final AutovalidateMode? autovalidateMode;
  final List<TextInputFormatter>? inputFormatters;

  const TextFieldCustom({
    super.key,
    required this.text,
    required this.controller,
    this.obscureText,
    this.validator,
    this.onPressed,
    this.type, this.autovalidateMode, this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      autovalidateMode: autovalidateMode,
      keyboardType: type,
      inputFormatters: inputFormatters,

      obscureText: obscureText ?? false,
      style: TextStyle(fontSize: 14),
      decoration: InputDecoration(
        suffixIcon:
            obscureText == null
                ? null
                : IconButton(
                  icon: Icon(
                    obscureText == true
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                  onPressed: onPressed,
                ),
        contentPadding: EdgeInsets.symmetric(vertical: 1, horizontal: 8),
        hintText: text,
        hintStyle: TextStyle(color: Themes.borderColor),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Themes.borderColor),
          borderRadius: BorderRadius.circular(10.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Themes.borderColor),
          borderRadius: BorderRadius.circular(10.0),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
          borderRadius: BorderRadius.circular(10.0),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
      controller: controller,
    );
  }
}
