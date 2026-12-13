import 'package:flutter/material.dart';
import 'package:share_it/theme/app_text.dart';
import 'package:share_it/widgets/dropdown_items.dart';

class AppTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? hint;
  final String? helper;
  final String? Function(String? value)? validator;
  final TextInputType? keyboardType;
  final bool obscureText;
  final int maxLines;

  const AppTextField({
    super.key,
    required this.label,
    required this.controller,
    this.hint,
    this.helper,
    this.validator,
    this.keyboardType,
    this.obscureText = false,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppText.label),
          const SizedBox(height: 4),
          TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            obscureText: obscureText,
            maxLines: maxLines,
            validator: validator,
            decoration: InputDecoration(hintText: hint, helperText: helper),
          ),
        ],
      ),
    );
  }
}

class AppDropdown extends StatelessWidget {
  final String label;
  final List<String> options;
  final String? value;
  final String? hint;
  final void Function(String? value) onChanged;
  final String? Function(String? value)? validator;

  const AppDropdown({
    super.key,
    required this.label,
    required this.options,
    required this.onChanged,
    this.value,
    this.hint,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppText.label),
          const SizedBox(height: 4),
          DropdownButtonFormField<String>(
            initialValue: value,
            isExpanded: true,
            hint: hint == null ? null : Text(hint ?? ''),
            items: dropdownItems(options),
            onChanged: onChanged,
            validator: validator,
          ),
        ],
      ),
    );
  }
}
