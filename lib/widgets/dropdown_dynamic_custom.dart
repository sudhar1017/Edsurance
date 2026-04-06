import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';

import '../theme_colors/colors.dart';

class DropdownDynamicCustom extends StatelessWidget {
  final List<dynamic> item;
  final String? selectedItem;
  final void Function(String?)? onchange;
  final String? Function(String?)? validator;
  final String hintText;
  final String? searchText;
  final AutovalidateMode? autoValidateMode;

  const DropdownDynamicCustom({
    super.key,
    this.selectedItem,
    required this.item,
    this.onchange,
    required this.hintText,
    this.validator,
     this.searchText,
    this.autoValidateMode,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    // final width = MediaQuery.of(context).size.width;
    return DropdownSearch<String>(
      items: item.map((value) => value.toString()).toList(),
      selectedItem: selectedItem,
      validator: validator,
      autoValidateMode: autoValidateMode,

      dropdownDecoratorProps: DropDownDecoratorProps(
        dropdownSearchDecoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(horizontal: 10),
          hintText: hintText,

          hintStyle: TextStyle(color: Themes.borderColor, fontSize: 13),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Themes.borderColor),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Themes.borderColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Themes.borderColor),
          ),
        ),
      ),
      popupProps: PopupProps.menu(
        showSearchBox: true,
        searchFieldProps: TextFieldProps(
          decoration: InputDecoration(
            isDense: true, // 👈 makes the text field more compact
            contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            hintText: searchText,
            hintStyle: TextStyle(fontSize: 13),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
        fit: FlexFit.loose,
        menuProps: MenuProps(
          backgroundColor: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        // 👇 Use this to control height
        containerBuilder: (context, popupWidget) {
          return Container(
            height: height * 0.18, // 👈 set your desired dropdown height here
            child: popupWidget,
          );
        },
        itemBuilder: (context, item, isSelected) {
          return Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 4.0,
              horizontal: 12.0,
            ), // adjust padding
            child: Text(
              item,
              style: TextStyle(
                // adjust text size
                height: 1.8, // 👈 reduce line height (default is ~1.3)
              ),
            ),
          );
        },
      ),
      onChanged: onchange,
    );
  }
}
