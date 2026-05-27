# DevKit Flutter 技术方案

## 1. 技术方案目标

本文档描述 DevKit Flutter 的技术实现方案，覆盖项目架构、模块拆分、状态管理、核心工具实现策略、测试方案和部署路线。

第一阶段目标是先完成一个可在 Chrome 中运行的 Flutter Web 工具箱。项目暂不依赖后端，所有核心能力都在浏览器本地完成。

## 2. 技术选型

### 2.1 基础技术栈

- Flutter 3.44.0
- Dart 3.12.0
- Flutter Web
- Material 3

选择 Flutter Web 的原因：

- 当前开发电脑配置有限，不适合一开始安装完整 Android Studio 和 Xcode。
- Flutter Web 可以直接通过 Chrome 运行和调试，启动成本低。
- 后续补齐 Android SDK 后，可以继续复用大部分业务逻辑和 UI 代码。
- 对作品集来说，Web 版本更容易在线展示。

### 2.2 状态管理

MVP 阶段优先使用 Flutter 原生能力和轻量状态管理。

推荐方案：

- 页面内部临时状态使用 `StatefulWidget`。
- 跨工具的主题、导航、偏好设置后续使用 `provider`。
- 工具转换逻辑保持为纯 Dart 函数，不直接依赖 Widget。

暂不直接引入复杂状态管理的原因：

- 当前工具多数是输入、转换、输出的局部状态。
- 过早引入复杂架构会增加学习和维护成本。
- 等到主题、历史记录、收藏工具等全局状态出现后再引入更合适。

### 2.3 路由方案

MVP 可以先使用单页面工具切换，不强依赖路由库。

第一阶段：

- 使用主框架中的 `selectedToolId` 控制当前工具。
- 桌面端通过侧边导航切换。
- 移动端通过底部导航或抽屉切换。

第二阶段：

- 如果需要支持 URL 直达某个工具页面，再引入 `go_router`。
- 示例路径：`/json`、`/timestamp`、`/base64`。

## 3. 整体架构

项目采用按功能模块拆分的结构，每个工具拥有独立目录，公共 UI 和工具函数放到 `shared` 中。

建议目录结构：

```text
lib/
  main.dart
  app/
    app.dart
    app_shell.dart
    app_theme.dart
    tool_registry.dart
  features/
    json_formatter/
      json_formatter_page.dart
      json_formatter_logic.dart
    timestamp_converter/
      timestamp_converter_page.dart
      timestamp_converter_logic.dart
    base64_codec/
      base64_codec_page.dart
      base64_codec_logic.dart
    url_codec/
      url_codec_page.dart
      url_codec_logic.dart
    regex_tester/
      regex_tester_page.dart
      regex_tester_logic.dart
    color_converter/
      color_converter_page.dart
      color_converter_logic.dart
  shared/
    models/
      tool_definition.dart
      tool_result.dart
    widgets/
      app_card.dart
      copy_button.dart
      tool_text_area.dart
      result_panel.dart
    utils/
      clipboard_utils.dart
      text_validation.dart
test/
  features/
    json_formatter/
    timestamp_converter/
    base64_codec/
    url_codec/
    regex_tester/
    color_converter/
```

## 4. 分层设计

### 4.1 UI 层

职责：

- 渲染页面和控件。
- 接收用户输入。
- 展示转换结果、错误提示、复制反馈。
- 适配桌面端和移动端布局。

UI 层不直接写复杂转换逻辑，只调用对应 feature 下的 logic 方法。

### 4.2 业务逻辑层

职责：

- JSON 格式化。
- 时间戳转换。
- Base64 编码 / 解码。
- URL 编码 / 解码。
- 正则匹配。
- 颜色格式转换。

这些逻辑使用纯 Dart 函数实现，方便单元测试，也方便未来迁移到 Android 端。

### 4.3 公共能力层

职责：

- 剪贴板操作。
- 通用输入框组件。
- 通用结果展示组件。
- 错误状态组件。
- 工具定义注册表。
- 主题配置。

公共组件只承载通用能力，不绑定某个具体工具。

## 5. 工具注册机制

为了方便扩展，每个工具通过统一的 `ToolDefinition` 注册。

设计字段：

```dart
class ToolDefinition {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final WidgetBuilder builder;
}
```

示例：

```dart
final tools = [
  ToolDefinition(
    id: 'json',
    title: 'JSON 格式化',
    description: '格式化、压缩和校验 JSON 文本',
    icon: Icons.data_object,
    builder: (_) => const JsonFormatterPage(),
  ),
];
```

收益：

- 新增工具时只需要新增 feature 目录并注册。
- 主框架不用关心具体工具内部逻辑。
- 后续可以基于注册表实现工具搜索、收藏和快捷入口。

## 6. 响应式布局方案

根据屏幕宽度切换布局：

- 大于等于 900px：桌面布局，左侧导航 + 右侧工具工作区。
- 600px 到 899px：平板布局，紧凑导航 + 单列工具区。
- 小于 600px：移动布局，顶部标题 + 底部导航或抽屉。

实现方式：

- 使用 `LayoutBuilder` 获取宽度。
- 使用固定断点控制布局。
- 工具输入区和输出区在桌面端可左右分栏，在移动端上下排列。

## 7. 核心工具实现方案

### 7.1 JSON 格式化

使用 Dart 标准库：

- `dart:convert`
- `jsonDecode`
- `JsonEncoder.withIndent`

处理流程：

1. 用户输入文本。
2. 尝试 `jsonDecode`。
3. 成功后使用缩进编码输出。
4. 失败时捕获异常并显示错误信息。

测试重点：

- 合法对象 JSON。
- 合法数组 JSON。
- 嵌套结构。
- 非法 JSON。
- 空输入。

### 7.2 时间戳转换

使用 Dart 标准库：

- `DateTime`

处理流程：

- 识别秒级和毫秒级时间戳。
- 使用 `DateTime.fromMillisecondsSinceEpoch` 转换为本地时间。
- 日期时间输入使用 `DateTime.tryParse`。
- 输出秒级和毫秒级时间戳。

测试重点：

- 秒级时间戳。
- 毫秒级时间戳。
- 当前时间。
- 非数字输入。
- 无效日期字符串。

### 7.3 Base64 编码 / 解码

使用 Dart 标准库：

- `dart:convert`
- `utf8`
- `base64`

处理流程：

- 编码：`utf8.encode` 后 `base64Encode`。
- 解码：`base64Decode` 后 `utf8.decode`。
- 捕获非法 Base64 和非法 UTF-8 异常。

测试重点：

- 英文文本。
- 中文文本。
- 符号和换行。
- 非法 Base64。

### 7.4 URL 编码 / 解码

使用 Dart 标准库：

- `Uri.encodeComponent`
- `Uri.decodeComponent`

处理流程：

- 编码时对完整输入做百分号编码。
- 解码时尝试解析百分号编码。
- 捕获异常并展示错误。

测试重点：

- 普通 URL。
- 中文参数。
- 空格和特殊符号。
- 格式异常的百分号编码。

### 7.5 正则表达式测试

使用 Dart 标准库：

- `RegExp`

处理流程：

- 用户输入 pattern。
- 构造 `RegExp`。
- 使用 `allMatches` 获取匹配结果。
- 输出匹配数量和匹配列表。
- 非法 pattern 捕获异常。

测试重点：

- 普通文本匹配。
- 多个匹配项。
- 无匹配。
- 非法正则。
- 大小写敏感配置。

### 7.6 颜色格式转换

优先支持 HEX 到 RGB，后续支持 HSL。

处理流程：

- 标准化输入，如 `#fff`、`fff`、`#ffffff`。
- 校验 HEX 长度和字符合法性。
- 转换为 RGB。
- 根据 RGB 计算 HSL。
- 显示颜色预览。

测试重点：

- 三位 HEX。
- 六位 HEX。
- 带 `#` 和不带 `#`。
- 非法字符。
- 边界颜色，如黑色、白色、红色。

## 8. 错误处理方案

所有工具统一采用明确结果状态：

```text
idle      初始状态
success   处理成功
error     输入非法或处理失败
empty     输入为空
```

UI 展示规则：

- 空输入时不显示技术异常。
- 非法输入显示面向用户的错误描述。
- 成功后显示结果和复制按钮。
- 复制成功显示短反馈，如 SnackBar。

## 9. 本地存储方案

MVP 第一版可以不做持久化。

后续加入本地存储时，优先保存：

- 主题偏好。
- 每个工具的最近输入。
- 最近使用工具。
- 收藏工具。

候选方案：

- Web 端轻量数据使用 `shared_preferences`。
- 如果后续数据结构变复杂，再考虑 Hive 或 Drift。

## 10. 测试方案

### 10.1 单元测试

重点覆盖每个工具的纯逻辑函数。

测试对象：

- JSON 格式化逻辑。
- 时间戳转换逻辑。
- Base64 编解码逻辑。
- URL 编解码逻辑。
- 正则匹配逻辑。
- 颜色转换逻辑。

### 10.2 Widget 测试

MVP 阶段可先覆盖关键公共组件：

- 复制按钮。
- 通用输入区域。
- 结果面板。
- 错误提示组件。

### 10.3 手动验收

每次完成一个工具后执行：

```bash
flutter analyze
flutter test
flutter run -d chrome
```

验收维度：

- 桌面宽度显示正常。
- 移动端宽度显示正常。
- 输入、转换、复制流程完整。
- 错误状态可理解。

## 11. 部署方案

第一阶段使用 GitHub Pages 部署 Flutter Web。

构建命令：

```bash
flutter build web --release --base-href /devkit_flutter/
```

部署方式：

- 使用 GitHub Actions 自动构建并发布到 GitHub Pages。
- 或者手动构建后推送到 `gh-pages` 分支。

推荐后续使用 GitHub Actions，便于展示工程完整度。

## 12. Git 分支和提交规范

分支建议：

- `main`：稳定版本。
- `feature/app-shell`：应用框架。
- `feature/json-formatter`：JSON 工具。
- `feature/timestamp-converter`：时间戳工具。

提交信息建议：

```text
docs: update technical design
feat: add json formatter
fix: handle invalid base64 input
test: add color converter tests
chore: configure github pages
```

## 13. 开发顺序

推荐实现顺序：

1. 创建 Flutter 项目。
2. 清理默认模板。
3. 搭建 `AppShell`。
4. 实现工具注册表。
5. 实现基础主题。
6. 实现 JSON 格式化。
7. 实现时间戳转换。
8. 实现 Base64 编码 / 解码。
9. 实现 URL 编码 / 解码。
10. 实现正则表达式测试。
11. 实现颜色格式转换。
12. 补充测试。
13. 部署到 GitHub Pages。
14. 更新 README 截图和在线预览地址。

## 14. 风险和应对

### 14.1 电脑配置较低

风险：

- 构建和热重载速度较慢。
- Android 模拟器不可用或体验差。

应对：

- 第一阶段只开发 Flutter Web。
- 主要使用 Chrome 调试。
- 暂不安装大型移动端工具链。

### 14.2 工具功能过多导致延期

风险：

- 一次性做太多工具，项目容易半成品。

应对：

- 先完成 4 个核心工具：JSON、时间戳、Base64、URL。
- 正则和颜色作为作品集完善阶段。
- 每个工具都做到输入、输出、错误、复制闭环。

### 14.3 UI 复杂度失控

风险：

- 过度设计界面影响核心功能推进。

应对：

- 先搭建稳定、清晰的工具型布局。
- 采用统一输入区、输出区、按钮和错误提示组件。
- 等功能稳定后再补充视觉细节。

## 15. 后续扩展

- 支持 Android 打包。
- 支持 PWA 安装。
- 增加工具搜索。
- 增加最近使用记录。
- 增加收藏工具。
- 增加更多开发者工具，如 JWT 解析、Hash 生成、文本 Diff。

