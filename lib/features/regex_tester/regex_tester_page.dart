import 'package:devkit_flutter/features/regex_tester/regex_tester_logic.dart';
import 'package:devkit_flutter/shared/models/tool_result.dart';
import 'package:devkit_flutter/shared/widgets/result_panel.dart';
import 'package:devkit_flutter/shared/widgets/tool_page_layout.dart';
import 'package:devkit_flutter/shared/widgets/tool_text_area.dart';
import 'package:flutter/material.dart';

class RegexTesterPage extends StatefulWidget {
  const RegexTesterPage({super.key});

  @override
  State<RegexTesterPage> createState() => _RegexTesterPageState();
}

class _RegexTesterPageState extends State<RegexTesterPage> {
  final _patternController = TextEditingController(text: r'\b\w+@\w+\.\w+\b');
  final _textController = TextEditingController(
    text: '联系 devkit@example.com 获取帮助。',
  );
  ToolResult _result = const ToolResult.idle();
  bool _caseSensitive = true;
  bool _multiLine = false;
  bool _dotAll = false;

  @override
  void dispose() {
    _patternController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ToolPageLayout(
      actions: [
        FilledButton.icon(
          onPressed: _runTest,
          icon: const Icon(Icons.play_arrow, size: 18),
          label: const Text('测试'),
        ),
      ],
      children: [
        TextField(
          controller: _patternController,
          onChanged: (_) => _clearResultOnInputChange(),
          decoration: InputDecoration(
            labelText: '正则表达式',
            hintText: r'例如 \d+ 或 \b\w+@\w+\.\w+\b',
            border: const OutlineInputBorder(),
            suffixIcon: IconButton(
              tooltip: '清空',
              onPressed: () {
                _patternController.clear();
                _resetResult();
              },
              icon: const Icon(Icons.clear),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 8,
          children: [
            FilterChip(
              selected: _caseSensitive,
              label: const Text('区分大小写'),
              onSelected: (value) => _setFlag(() => _caseSensitive = value),
            ),
            FilterChip(
              selected: _multiLine,
              label: const Text('多行模式'),
              onSelected: (value) => _setFlag(() => _multiLine = value),
            ),
            FilterChip(
              selected: _dotAll,
              label: const Text('点号匹配换行'),
              onSelected: (value) => _setFlag(() => _dotAll = value),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ToolTextArea(
          controller: _textController,
          label: '测试文本',
          hintText: '输入需要匹配的文本',
          onChanged: (_) => _clearResultOnInputChange(),
          onClear: _resetResult,
        ),
        const SizedBox(height: 16),
        ResultPanel(result: _result),
      ],
    );
  }

  void _runTest() {
    try {
      final result = RegexTesterLogic.test(
        pattern: _patternController.text,
        text: _textController.text,
        caseSensitive: _caseSensitive,
        multiLine: _multiLine,
        dotAll: _dotAll,
      );
      setState(() {
        _result = ToolResult.success(
          title: '正则匹配结果',
          content: result.toDisplayText(),
        );
      });
    } on FormatException catch (error) {
      setState(() {
        _result = ToolResult.error(message: error.message);
      });
    }
  }

  void _setFlag(VoidCallback update) {
    setState(() {
      update();
      _result = const ToolResult.idle();
    });
  }

  void _resetResult() {
    setState(() {
      _result = const ToolResult.idle();
    });
  }

  void _clearResultOnInputChange() {
    if (_result.status == ToolResultStatus.idle) {
      return;
    }
    _resetResult();
  }
}
