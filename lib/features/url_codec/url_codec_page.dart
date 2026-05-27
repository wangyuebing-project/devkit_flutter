import 'package:devkit_flutter/features/url_codec/url_codec_logic.dart';
import 'package:devkit_flutter/shared/models/tool_result.dart';
import 'package:devkit_flutter/shared/widgets/result_panel.dart';
import 'package:devkit_flutter/shared/widgets/tool_page_layout.dart';
import 'package:devkit_flutter/shared/widgets/tool_text_area.dart';
import 'package:flutter/material.dart';

class UrlCodecPage extends StatefulWidget {
  const UrlCodecPage({super.key});

  @override
  State<UrlCodecPage> createState() => _UrlCodecPageState();
}

class _UrlCodecPageState extends State<UrlCodecPage> {
  final _controller = TextEditingController(
    text: 'name=张三&tool=DevKit Flutter',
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
          onPressed: _encode,
          icon: const Icon(Icons.arrow_upward, size: 18),
          label: const Text('编码'),
        ),
        OutlinedButton.icon(
          onPressed: _decode,
          icon: const Icon(Icons.arrow_downward, size: 18),
          label: const Text('解码'),
        ),
      ],
      children: [
        ToolTextArea(
          controller: _controller,
          label: 'URL 文本输入',
          hintText: '输入 URL 参数、中文或百分号编码文本',
          onChanged: (_) => _clearResultOnInputChange(),
          onClear: _reset,
        ),
        const SizedBox(height: 16),
        ResultPanel(result: _result),
      ],
    );
  }

  void _encode() {
    _run(UrlCodecLogic.encodeText, title: 'URL 编码结果');
  }

  void _decode() {
    _run(UrlCodecLogic.decodeText, title: 'URL 解码结果');
  }

  void _run(String Function(String input) transform, {required String title}) {
    final input = _controller.text;
    if (input.isEmpty) {
      setState(() {
        _result = const ToolResult.empty(message: '请输入需要处理的 URL 文本。');
      });
      return;
    }

    try {
      setState(() {
        _result = ToolResult.success(title: title, content: transform(input));
      });
    } on FormatException {
      setState(() {
        _result = const ToolResult.error(message: 'URL 编码格式无效，无法解码。');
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
}
