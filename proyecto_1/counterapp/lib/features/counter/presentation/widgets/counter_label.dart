import 'package:flutter/material.dart';
import 'package:counterapp/core/theme/text_styles.dart';

/// Un widget que muestra una etiqueta textual que cambia entre singular y plural
/// basado en el valor del contador.
class CounterLabel extends StatelessWidget {
  final int count;

  const CounterLabel({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    // Determina el texto basado en el valor del contador.
    final String text = (count == 1) ? 'click...' : 'clicks...';

    return Text(
      text,
      style: TextStyles.counterLabel,
    );
  }
}
