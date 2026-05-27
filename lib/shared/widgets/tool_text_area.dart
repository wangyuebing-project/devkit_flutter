import 'package:flutter/material.dart';

class ToolTextArea extends StatelessWidget {
  const ToolTextArea({
    required this.controller,
    required this.label,
    this.hintText,
    this.minLines = 8,
    this.maxLines = 14,
    this.onChanged,
    this.onClear,
    super.key,
  });

  final TextEditingController controller;
  final String label;
  final String? hintText;
  final int minLines;
  final int maxLines;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      minLines: minLines,
      maxLines: maxLines,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        hintText: hintText,
        alignLabelWithHint: true,
        border: const OutlineInputBorder(),
        suffixIcon: IconButton(
          tooltip: '清空',
          onPressed: () {
            controller.clear();
            onClear?.call();
          },
          icon: const Icon(Icons.clear),
        ),
      ),
    );
  }
}
