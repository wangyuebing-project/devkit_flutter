import 'package:devkit_flutter/app/tool_placeholder_page.dart';
import 'package:devkit_flutter/features/base64_codec/base64_codec_page.dart';
import 'package:devkit_flutter/features/color_converter/color_converter_page.dart';
import 'package:devkit_flutter/features/json_formatter/json_formatter_page.dart';
import 'package:devkit_flutter/features/regex_tester/regex_tester_page.dart';
import 'package:devkit_flutter/features/timestamp_converter/timestamp_converter_page.dart';
import 'package:devkit_flutter/features/url_codec/url_codec_page.dart';
import 'package:devkit_flutter/shared/models/tool_definition.dart';
import 'package:flutter/material.dart';

final List<ToolDefinition> appTools = [
  _tool(
    id: 'json',
    title: 'JSON 格式化',
    shortTitle: 'JSON',
    description: '格式化、压缩和校验 JSON 文本',
    icon: Icons.data_object,
    builder: (_) => const JsonFormatterPage(),
  ),
  _tool(
    id: 'timestamp',
    title: '时间戳转换',
    shortTitle: '时间戳',
    description: '秒级、毫秒级时间戳和日期时间互转',
    icon: Icons.schedule,
    builder: (_) => const TimestampConverterPage(),
  ),
  _tool(
    id: 'base64',
    title: 'Base64 编码 / 解码',
    shortTitle: 'Base64',
    description: '处理 UTF-8 文本和 Base64 字符串',
    icon: Icons.code,
    builder: (_) => const Base64CodecPage(),
  ),
  _tool(
    id: 'url',
    title: 'URL 编码 / 解码',
    shortTitle: 'URL',
    description: '处理 URL 参数和百分号编码',
    icon: Icons.link,
    builder: (_) => const UrlCodecPage(),
  ),
  _tool(
    id: 'regex',
    title: '正则表达式测试',
    shortTitle: '正则',
    description: '测试正则表达式并查看匹配结果',
    icon: Icons.manage_search,
    builder: (_) => const RegexTesterPage(),
  ),
  _tool(
    id: 'color',
    title: '颜色格式转换',
    shortTitle: '颜色',
    description: '转换 HEX、RGB 和 HSL 颜色格式',
    icon: Icons.palette_outlined,
    builder: (_) => const ColorConverterPage(),
  ),
];

ToolDefinition _tool({
  required String id,
  required String title,
  required String shortTitle,
  required String description,
  required IconData icon,
  WidgetBuilder? builder,
}) {
  late final ToolDefinition tool;
  tool = ToolDefinition(
    id: id,
    title: title,
    shortTitle: shortTitle,
    description: description,
    icon: icon,
    builder: builder ?? (_) => ToolPlaceholderPage(tool: tool),
  );
  return tool;
}
