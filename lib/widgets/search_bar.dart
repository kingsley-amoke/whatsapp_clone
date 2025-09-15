import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key, required this.searchController});

  final TextEditingController searchController;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: searchController,
      decoration: InputDecoration(
        hint: Text('Search'),
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 3, horizontal: 5),
        filled: true,
        fillColor: Color.fromRGBO(255, 255, 255, 0.2),
        prefixIcon: Icon(CupertinoIcons.search, size: 15),
        prefixIconConstraints: BoxConstraints.tight(Size(20, 14)),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Color.fromRGBO(255, 255, 255, 0.2)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Color.fromRGBO(255, 255, 255, 0.2)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Color.fromRGBO(255, 255, 255, 0.2)),
        ),
      ),
    );
  }
}
