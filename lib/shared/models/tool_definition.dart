import 'package:flutter/material.dart';

class ToolDefinition {
  const ToolDefinition({
    required this.id,
    required this.title,
    required this.shortTitle,
    required this.description,
    required this.icon,
    required this.builder,
  });

  final String id;
  final String title;
  final String shortTitle;
  final String description;
  final IconData icon;
  final WidgetBuilder builder;
}
