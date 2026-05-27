# DevKit Flutter

一个使用 Flutter 构建的本地优先开发者工具箱。

项目第一阶段优先支持 Flutter Web，可以直接在 Chrome 中开发和预览，不依赖 Android Studio、Xcode 或后端服务。

## 项目状态

MVP 工具已完成：JSON、时间戳、Base64、URL、正则表达式和颜色格式转换均已接入。

已完成文档：

- [需求文档](docs/requirements.md)
- [技术方案](docs/technical-design.md)
- [实现步骤](docs/implementation-plan.md)

## MVP 计划功能

- JSON 格式化
- 时间戳转换
- Base64 编码 / 解码
- URL 编码 / 解码
- 正则表达式测试
- 颜色格式转换

## 技术方向

- Flutter
- Dart
- Flutter Web
- 本地优先的数据处理
- 模块化工具架构
- 响应式布局

## 本地开发

需要先安装 Flutter SDK。

```bash
flutter --version
```

可以通过 Chrome 运行：

```bash
flutter run -d chrome
```

## 项目目标

这个项目不仅是一个工具集合，也会作为个人作品集项目，用来展示：

- Flutter 页面开发能力
- 工具型产品的交互设计
- 模块化代码组织
- 本地数据处理能力
- Flutter Web 适配能力
- 后续扩展到 Android 客户端的可能性
