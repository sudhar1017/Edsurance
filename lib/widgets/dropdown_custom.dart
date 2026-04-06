import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';

import '../model_class/country_model.dart';
import '../theme_colors/colors.dart';

class DropdownCustom extends StatefulWidget {
  final List<CountryModel>? item;
  final List<String>? item1;
  final String? selectedItem;
  final void Function(String?)? onchange;
  final String? Function(String?)? validator;
  final String hintText;
  final String? searchText;
  final bool showSearchBox;
  final double height2;

  const DropdownCustom({
    super.key,
    this.selectedItem,
    this.item,
    this.onchange,
    required this.hintText,
    this.validator,
     this.searchText,
    this.item1,
    this.showSearchBox = true,
    this.height2 = 0.2,
  });

  @override
  State<DropdownCustom> createState() => _DropdownCustomState();
}

class _DropdownCustomState extends State<DropdownCustom> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return DropdownSearch<String>(
      items:
          widget.item1 != null
              ? widget.item1!.map((value) => value).toList()
              : widget.item!.map((value) => value.name).toList(),
      selectedItem: widget.selectedItem,
      validator: widget.validator,
      dropdownDecoratorProps: DropDownDecoratorProps(
        dropdownSearchDecoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(horizontal: 10),
          hintText: widget.hintText,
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
        showSearchBox: widget.showSearchBox,
        searchFieldProps: TextFieldProps(
          decoration: InputDecoration(
            isDense: true, // 👈 makes the text field more compact
            contentPadding: EdgeInsets.symmetric(
              vertical: 8,
              horizontal: 12,
            ), //
            hintText: widget.searchText,
            hintStyle: TextStyle(fontSize: 13),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
        fit: FlexFit.loose,
        menuProps: MenuProps(
          backgroundColor: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        containerBuilder: (context, popupWidget) {
          return Container(
            height:
                height *
                widget.height2, // 👈 set your desired dropdown height here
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
      onChanged: widget.onchange,
    );
  }
}
