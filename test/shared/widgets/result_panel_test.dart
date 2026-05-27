import 'package:devkit_flutter/shared/models/tool_result.dart';
import 'package:devkit_flutter/shared/widgets/result_panel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows success content and enabled copy action', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ResultPanel(
            result: ToolResult.success(title: '转换成功', content: 'hello world'),
          ),
        ),
      ),
    );

    expect(find.text('转换成功'), findsOneWidget);
    expect(find.text('hello world'), findsOneWidget);
    expect(find.text('复制'), findsOneWidget);
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).enabled,
      isTrue,
    );
  });
}
