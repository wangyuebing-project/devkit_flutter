import 'package:devkit_flutter/shared/models/tool_definition.dart';
import 'package:devkit_flutter/shared/models/tool_result.dart';
import 'package:devkit_flutter/shared/widgets/result_panel.dart';
import 'package:devkit_flutter/shared/widgets/tool_page_layout.dart';
import 'package:flutter/material.dart';

class ToolPlaceholderPage extends StatelessWidget {
  const ToolPlaceholderPage({required this.tool, super.key});

  final ToolDefinition tool;

  @override
  Widget build(BuildContext context) {
    return ToolPageLayout(
      actions: [
        OutlinedButton.icon(
          onPressed: null,
          icon: const Icon(Icons.construction, size: 18),
          label: const Text('即将实现'),
        ),
      ],
      children: [
        ResultPanel(
          result: ToolResult.empty(
            title: '阶段 4：公共组件',
            message: '${tool.title} 已经接入统一工具页面布局、结果面板和复制按钮。后续阶段会替换为真实工具功能。',
          ),
        ),
      ],
    );
  }
}
