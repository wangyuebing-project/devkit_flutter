import 'package:flutter/material.dart';

import 'app_shell.dart';
import 'app_theme.dart';

class DevKitApp extends StatelessWidget {
  const DevKitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DevKit Flutter',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      home: const AppShell(),
    );
  }
}
