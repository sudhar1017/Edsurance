import 'package:flutter/material.dart';

import '../theme_colors/colors.dart';

class AllModuleSearch extends StatefulWidget {
  final String text;

  final void Function(String)? onChanged;

  const AllModuleSearch({
    super.key,
    required this.text,
   this.onChanged,
  });

  @override
  State<AllModuleSearch> createState() => _AllModuleSearchState();
}

class _AllModuleSearchState extends State<AllModuleSearch> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: TextStyle(fontSize: 14),
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        hoverColor: Colors.white,
        contentPadding: EdgeInsets.symmetric(vertical: 1, horizontal: 15),
        hintText: widget.text,
        hintStyle: TextStyle(color: Themes.borderColor),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Themes.borderColor),
          borderRadius: BorderRadius.circular(25.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Themes.borderColor),
          borderRadius: BorderRadius.circular(25.0),
        ),
      ),

    );
  }
}
