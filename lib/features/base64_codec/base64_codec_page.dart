import 'package:devkit_flutter/features/base64_codec/base64_codec_logic.dart';
import 'package:devkit_flutter/shared/models/tool_result.dart';
import 'package:devkit_flutter/shared/widgets/result_panel.dart';
import 'package:devkit_flutter/shared/widgets/tool_page_layout.dart';
import 'package:devkit_flutter/shared/widgets/tool_text_area.dart';
import 'package:flutter/material.dart';

class Base64CodecPage extends StatefulWidget {
  const Base64CodecPage({super.key});

  @override
  State<Base64CodecPage> createState() => _Base64CodecPageState();
}

class _Base64CodecPageState extends State<Base64CodecPage> {
  final _controller = TextEditingController(text: 'DevKit Flutter 工具箱');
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
          icon: const Icon(Icons.lock_outline, size: 18),
          label: const Text('编码'),
        ),
        OutlinedButton.icon(
          onPressed: _decode,
          icon: const Icon(Icons.lock_open, size: 18),
          label: const Text('解码'),
        ),
      ],
      children: [
        ToolTextArea(
          controller: _controller,
          label: '文本输入',
          hintText: '输入普通文本或 Base64 字符串',
          onChanged: (_) => _clearResultOnInputChange(),
          onClear: _reset,
        ),
        const SizedBox(height: 16),
        ResultPanel(result: _result),
      ],
    );
  }

  void _encode() {
    final input = _controller.text;
    if (input.isEmpty) {
      _setEmpty();
      return;
    }
    setState(() {
      _result = ToolResult.success(
        title: 'Base64 编码结果',
        content: Base64CodecLogic.encodeText(input),
      );
    });
  }

  void _decode() {
    final input = _controller.text.trim();
    if (input.isEmpty) {
      _setEmpty();
      return;
    }

    try {
      setState(() {
        _result = ToolResult.success(
          title: 'Base64 解码结果',
          content: Base64CodecLogic.decodeText(input),
        );
      });
    } on FormatException {
      setState(() {
        _result = const ToolResult.error(message: 'Base64 格式无效，无法解码。');
      });
    }
  }

  void _setEmpty() {
    setState(() {
      _result = const ToolResult.empty(message: '请输入需要处理的文本。');
    });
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
