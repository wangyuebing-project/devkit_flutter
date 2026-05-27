import 'package:devkit_flutter/app/tool_registry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('registers six unique MVP tools', () {
    final ids = appTools.map((tool) => tool.id).toSet();

    expect(appTools, hasLength(6));
    expect(ids, hasLength(appTools.length));
    expect(
      ids,
      containsAll(['json', 'timestamp', 'base64', 'url', 'regex', 'color']),
    );
  });
}
