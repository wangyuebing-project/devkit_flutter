import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CopyButton extends StatelessWidget {
  const CopyButton({required this.value, this.label = '复制', super.key});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: value.isEmpty ? null : () => _copy(context),
      icon: const Icon(Icons.copy, size: 18),
      label: Text(label),
    );
  }

  Future<void> _copy(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);

    try {
      await Clipboard.setData(ClipboardData(text: value));
      messenger.showSnackBar(const SnackBar(content: Text('已复制到剪贴板')));
    } catch (_) {
      messenger.showSnackBar(const SnackBar(content: Text('复制失败，请手动复制')));
    }
  }
}
