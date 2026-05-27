import 'package:devkit_flutter/features/json_formatter/json_formatter_logic.dart';
import 'package:devkit_flutter/shared/models/tool_result.dart';
import 'package:devkit_flutter/shared/widgets/result_panel.dart';
import 'package:devkit_flutter/shared/widgets/tool_page_layout.dart';
import 'package:devkit_flutter/shared/widgets/tool_text_area.dart';
import 'package:flutter/material.dart';

class JsonFormatterPage extends StatefulWidget {
  const JsonFormatterPage({super.key});

  @override
  State<JsonFormatterPage> createState() => _JsonFormatterPageState();
}

class _JsonFormatterPageState extends State<JsonFormatterPage> {
  final _controller = TextEditingController(
    text: '{"name":"DevKit","tools":["json","timestamp"],"enabled":true}',
  );
  ToolResult _result = const ToolResult.idle();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ToolPageLayout(
      actions: [
        FilledButton.icon(
          onPressed: _format,
          icon: const Icon(Icons.format_align_left, size: 18),
          label: const Text('格式化'),
        ),
        OutlinedButton.icon(
          onPressed: _compact,
          icon: const Icon(Icons.compress, size: 18),
          label: const Text('压缩'),
        ),
      ],
      children: [
        ToolTextArea(
          controller: _controller,
          label: 'JSON 输入',
          hintText: '粘贴 JSON 文本，例如 {"name":"DevKit"}',
          onChanged: (_) => _clearResultOnInputChange(),
          onClear: _reset,
        ),
        const SizedBox(height: 16),
        ResultPanel(result: _result),
      ],
    );
  }

  void _format() {
    _run(JsonFormatterLogic.format, successTitle: 'JSON 已格式化');
  }

  void _compact() {
    _run(JsonFormatterLogic.compact, successTitle: 'JSON 已压缩');
  }

  void _run(
    String Function(String input) transform, {
    required String successTitle,
  }) {
    final input = _controller.text.trim();

    if (input.isEmpty) {
      setState(() {
        _result = const ToolResult.empty(message: '请输入需要处理的 JSON 文本。');
      });
      return;
    }

    try {
      final output = transform(input);
      setState(() {
        _result = ToolResult.success(title: successTitle, content: output);
      });
    } on FormatException catch (error) {
      setState(() {
        _result = ToolResult.error(message: _formatErrorMessage(error));
      });
    } catch (_) {
      setState(() {
        _result = const ToolResult.error(message: 'JSON 处理失败，请检查输入内容。');
      });
    }
  }

  void _reset() {
    setState(() {
      _controller.clear();
      _result = const ToolResult.idle();
    });
  }

  void _clearResultOnInputChange() {
    if (_result.status == ToolResultStatus.idle) {
      return;
    }
    setState(() {
      _result = const ToolResult.idle();
    });
  }

  String _formatErrorMessage(FormatException error) {
    final message = error.message;
    final offset = error.offset;
    if (offset == null) {
      return 'JSON 格式错误：$message';
    }
    return 'JSON 格式错误：$message，位置 $offset。';
  }
}
