import 'package:flutter/material.dart';

class ToolPageLayout extends StatelessWidget {
  const ToolPageLayout({
    required this.children,
    this.actions = const [],
    super.key,
  });

  final List<Widget> children;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (actions.isNotEmpty) ...[
          Wrap(spacing: 8, runSpacing: 8, children: actions),
          const SizedBox(height: 16),
        ],
        ...children,
      ],
    );
  }
}
