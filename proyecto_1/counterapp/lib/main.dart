import 'package:counterapp/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:counterapp/features/counter/presentation/pages/counter_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Counter App',
      theme: AppTheme.getTheme(),
      debugShowCheckedModeBanner: false,
      home: const CounterPage(),
    );
  }
}
