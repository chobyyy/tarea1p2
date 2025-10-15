import 'package:flutter/material.dart';
import 'package:counterapp/core/theme/text_styles.dart';

/// Un widget que muestra el valor numérico del contador.
class CounterValue extends StatelessWidget {
  final int count;

  const CounterValue({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Text(
      '$count',
      style: TextStyles.counterNumber,
    );
  }
}
