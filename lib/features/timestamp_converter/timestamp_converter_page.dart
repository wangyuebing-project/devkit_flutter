import 'package:devkit_flutter/features/timestamp_converter/timestamp_converter_logic.dart';
import 'package:devkit_flutter/shared/models/tool_result.dart';
import 'package:devkit_flutter/shared/widgets/result_panel.dart';
import 'package:devkit_flutter/shared/widgets/tool_page_layout.dart';
import 'package:devkit_flutter/shared/widgets/tool_text_area.dart';
import 'package:flutter/material.dart';

class TimestampConverterPage extends StatefulWidget {
  const TimestampConverterPage({super.key});

  @override
  State<TimestampConverterPage> createState() => _TimestampConverterPageState();
}

class _TimestampConverterPageState extends State<TimestampConverterPage> {
  final _controller = TextEditingController(text: '1700000000');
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
          onPressed: _convert,
          icon: const Icon(Icons.sync_alt, size: 18),
          label: const Text('转换'),
        ),
        OutlinedButton.icon(
          onPressed: _useCurrentTime,
          icon: const Icon(Icons.access_time, size: 18),
          label: const Text('当前时间'),
        ),
      ],
      children: [
        ToolTextArea(
          controller: _controller,
          label: '时间输入',
          hintText: '输入 Unix 秒、Unix 毫秒或日期时间，例如 1700000000',
          minLines: 3,
          maxLines: 5,
          onChanged: (_) => _clearResultOnInputChange(),
          onClear: _reset,
        ),
        const SizedBox(height: 16),
        ResultPanel(result: _result),
      ],
    );
  }

  void _convert() {
    _run(() => TimestampConverterLogic.parse(_controller.text));
  }

  void _useCurrentTime() {
    final conversion = TimestampConverterLogic.current();
    _controller.text = conversion.unixMilliseconds.toString();
    _setSuccess(conversion);
  }

  void _run(TimestampConversion Function() convert) {
    try {
      _setSuccess(convert());
    } on FormatException catch (error) {
      setState(() {
        _result = ToolResult.error(message: error.message);
      });
    }
  }

  void _setSuccess(TimestampConversion conversion) {
    setState(() {
      _result = ToolResult.success(
        title: '时间戳转换结果',
        content: conversion.toDisplayText(),
      );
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
