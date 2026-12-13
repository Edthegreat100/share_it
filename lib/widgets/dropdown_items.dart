import 'package:flutter/material.dart';

List<DropdownMenuItem<String>> dropdownItems(List<String> options) {
  final items = <DropdownMenuItem<String>>[];
  for (final option in options) {
    items.add(DropdownMenuItem(value: option, child: Text(option)));
  }
  return items;
}
