import 'package:devkit_flutter/features/color_converter/color_converter_logic.dart';
import 'package:devkit_flutter/shared/models/tool_result.dart';
import 'package:devkit_flutter/shared/widgets/result_panel.dart';
import 'package:devkit_flutter/shared/widgets/tool_page_layout.dart';
import 'package:flutter/material.dart';

class ColorConverterPage extends StatefulWidget {
  const ColorConverterPage({super.key});

  @override
  State<ColorConverterPage> createState() => _ColorConverterPageState();
}

class _ColorConverterPageState extends State<ColorConverterPage> {
  final _controller = TextEditingController(text: '#2563EB');
  ToolResult _result = const ToolResult.idle();
  ColorConversion? _conversion;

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
          onPressed: _convert,
          icon: const Icon(Icons.palette_outlined, size: 18),
          label: const Text('转换'),
        ),
      ],
      children: [
        TextField(
          controller: _controller,
          onChanged: (_) => _clearResultOnInputChange(),
          decoration: InputDecoration(
            labelText: 'HEX 颜色',
            hintText: '例如 #2563EB、fff、000000',
            border: const OutlineInputBorder(),
            suffixIcon: IconButton(
              tooltip: '清空',
              onPressed: _reset,
              icon: const Icon(Icons.clear),
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (_conversion != null) ...[
          _ColorPreview(conversion: _conversion!),
          const SizedBox(height: 16),
        ],
        ResultPanel(result: _result),
      ],
    );
  }

  void _convert() {
    final input = _controller.text;
    if (input.trim().isEmpty) {
      setState(() {
        _conversion = null;
        _result = const ToolResult.empty(message: '请输入 HEX 颜色值。');
      });
      return;
    }

    try {
      final conversion = ColorConverterLogic.parseHex(input);
      setState(() {
        _conversion = conversion;
        _result = ToolResult.success(
          title: '颜色转换结果',
          content: conversion.toDisplayText(),
        );
      });
    } on FormatException catch (error) {
      setState(() {
        _conversion = null;
        _result = ToolResult.error(message: error.message);
      });
    }
  }

  void _reset() {
    setState(() {
      _controller.clear();
      _conversion = null;
      _result = const ToolResult.idle();
    });
  }

  void _clearResultOnInputChange() {
    if (_result.status == ToolResultStatus.idle && _conversion == null) {
      return;
    }
    setState(() {
      _conversion = null;
      _result = const ToolResult.idle();
    });
  }
}

class _ColorPreview extends StatelessWidget {
  const _ColorPreview({required this.conversion});

  final ColorConversion conversion;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: Color(conversion.argbValue),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      alignment: Alignment.center,
      child: Text(
        conversion.hex,
        style: theme.textTheme.titleMedium?.copyWith(
          color: _textColor(),
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  Color _textColor() {
    final brightness =
        (conversion.red * 299 +
            conversion.green * 587 +
            conversion.blue * 114) /
        1000;
    return brightness >= 140 ? Colors.black : Colors.white;
  }
}
