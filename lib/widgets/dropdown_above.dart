import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';

import '../model_class/country_model.dart';
import '../service_class/board_service.dart';
import '../theme_colors/colors.dart';

class DropdownAbove extends StatefulWidget {
  final List<CountryModel>? item;
  final List<BoardService>? item2;
  final String? selectedItem;
  final void Function(String?)? onchange;
  final String? Function(String?)? validator;
  final String hintText;
  final String searchText;
  final AutovalidateMode? autoValidate;

  const DropdownAbove({
    super.key,
    this.selectedItem,
    this.item,
    this.onchange,
    required this.hintText,
    this.validator,
    required this.searchText,
    this.item2,
    this.autoValidate,
  });

  @override
  State<DropdownAbove> createState() => _DropdownAboveState();
}

class _DropdownAboveState extends State<DropdownAbove> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return DropdownSearch<String>(
      items:
          widget.item2 != null
              ? widget.item2!.map((value) => value.board).toList()
              : widget.item!.map((value) => value.name).toList(),
      selectedItem: widget.selectedItem,
      validator: widget.validator,
      onChanged: widget.onchange,
      autoValidateMode:widget.autoValidate,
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
        showSearchBox: true,
        fit: FlexFit.loose,
        constraints: BoxConstraints(maxHeight: height * 0.3),
        searchFieldProps: TextFieldProps(
          decoration: InputDecoration(
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 8,
              horizontal: 12,
            ),
            hintText: widget.searchText,
            hintStyle: const TextStyle(fontSize: 13),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
        menuProps: const MenuProps(
          backgroundColor: Colors.transparent, // 👈 prevents double background
          elevation: 0, // 👈 removes inner shadow
        ),

        /// 👇 Key point: override entire dropdown layer
        containerBuilder: (context, popupWidget) {
          return Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                bottom:
                    height *
                    0.17, // ⬆ adjust this to place above the dropdown field
                left: 0,
                right: 0,
                child: Material(
                  elevation: 4,
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    height: height * 0.2,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: popupWidget, // only one visible list
                  ),
                ),
              ),
            ],
          );
        },

        itemBuilder: (context, item, isSelected) {
          return Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 4.0,
              horizontal: 12.0,
            ),
            child: Text(
              item,
              style: const TextStyle(fontSize: 14, height: 2.0),
            ),
          );
        },
      ),
    );
  }
}
