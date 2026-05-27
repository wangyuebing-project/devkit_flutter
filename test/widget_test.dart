import 'package:devkit_flutter/app/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows app shell and json formatter', (tester) async {
    await tester.pumpWidget(const DevKitApp());

    expect(find.text('DevKit Flutter'), findsOneWidget);
    expect(find.text('JSON 格式化'), findsOneWidget);
    expect(find.text('JSON 输入'), findsOneWidget);
    expect(find.text('格式化'), findsOneWidget);
    expect(find.text('压缩'), findsOneWidget);
  });

  testWidgets('shows compact tool grid on narrow screens', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const DevKitApp());

    expect(find.text('JSON'), findsOneWidget);
    expect(find.text('时间戳'), findsOneWidget);
    expect(find.text('Base64'), findsOneWidget);
    expect(find.text('URL'), findsOneWidget);
    expect(find.text('正则'), findsOneWidget);
    expect(find.text('颜色'), findsOneWidget);
  });

  testWidgets('formats json from the UI', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1200, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const DevKitApp());

    await tester.enterText(find.byType(TextField), '{"name":"DevKit"}');
    await tester.tap(find.widgetWithText(FilledButton, '格式化'));
    await tester.pump();

    expect(find.text('JSON 已格式化'), findsOneWidget);
    expect(find.textContaining('"name": "DevKit"'), findsOneWidget);
  });

  testWidgets('shows invalid json error from the UI', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1200, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const DevKitApp());

    await tester.enterText(find.byType(TextField), '{"name":}');
    await tester.tap(find.widgetWithText(FilledButton, '格式化'));
    await tester.pump();

    expect(find.textContaining('JSON 格式错误'), findsOneWidget);
  });

  testWidgets('opens each MVP tool from compact grid', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const DevKitApp());

    for (final label in ['时间戳', 'Base64', 'URL', '正则', '颜色']) {
      await tester.tap(find.text(label).first);
      await tester.pump();
      expect(find.text(label), findsWidgets);
    }
  });
}
