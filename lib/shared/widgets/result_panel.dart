import 'package:devkit_flutter/shared/models/tool_result.dart';
import 'package:devkit_flutter/shared/widgets/copy_button.dart';
import 'package:flutter/material.dart';

class ResultPanel extends StatelessWidget {
  const ResultPanel({required this.result, super.key});

  final ToolResult result;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final content = result.content;

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 160),
      decoration: BoxDecoration(
        color: _backgroundColor(colorScheme),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _borderColor(colorScheme)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(_statusIcon(), color: _iconColor(colorScheme)),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      result.title ?? _defaultTitle(),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (result.message != null) ...[
                      const SizedBox(height: 4),
                      Text(result.message!),
                    ],
                  ],
                ),
              ),
              if (content != null) CopyButton(value: content),
            ],
          ),
          if (content != null) ...[
            const SizedBox(height: 16),
            SelectableText(
              content,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontFamily: 'monospace',
              ),
            ),
          ],
        ],
      ),
    );
  }

  Color _backgroundColor(ColorScheme colorScheme) {
    return switch (result.status) {
      ToolResultStatus.success => colorScheme.primaryContainer.withAlpha(82),
      ToolResultStatus.error => colorScheme.errorContainer.withAlpha(95),
      ToolResultStatus.empty => colorScheme.surfaceContainerHigh,
      ToolResultStatus.idle => colorScheme.surfaceContainerHigh,
    };
  }

  Color _borderColor(ColorScheme colorScheme) {
    return switch (result.status) {
      ToolResultStatus.success => colorScheme.primary.withAlpha(115),
      ToolResultStatus.error => colorScheme.error.withAlpha(115),
      ToolResultStatus.empty => colorScheme.outlineVariant,
      ToolResultStatus.idle => colorScheme.outlineVariant,
    };
  }

  Color _iconColor(ColorScheme colorScheme) {
    return switch (result.status) {
      ToolResultStatus.success => colorScheme.primary,
      ToolResultStatus.error => colorScheme.error,
      ToolResultStatus.empty => colorScheme.onSurfaceVariant,
      ToolResultStatus.idle => colorScheme.onSurfaceVariant,
    };
  }

  IconData _statusIcon() {
    return switch (result.status) {
      ToolResultStatus.success => Icons.check_circle_outline,
      ToolResultStatus.error => Icons.error_outline,
      ToolResultStatus.empty => Icons.info_outline,
      ToolResultStatus.idle => Icons.pending_outlined,
    };
  }

  String _defaultTitle() {
    return switch (result.status) {
      ToolResultStatus.success => '处理结果',
      ToolResultStatus.error => '输入有误',
      ToolResultStatus.empty => '等待输入',
      ToolResultStatus.idle => '准备就绪',
    };
  }
}
