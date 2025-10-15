import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/counter_cubit.dart';

/// Un widget que agrupa los botones de control para el contador.
/// Incluye botones para decrementar, restablecer e incrementar el valor.
class CounterControls extends StatelessWidget {
  const CounterControls({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Botón de Decrementar
        Expanded(
          child: FilledButton.icon(
            onPressed: () => context.read<CounterCubit>().decrement(),
            icon: const Icon(Icons.remove),
            label: const Text('Decrementar'),
          ),
        ),
        const SizedBox(width: 16),

        // Botón de Restablecer
        Expanded(
          child: FilledButton.icon(
            onPressed: () => context.read<CounterCubit>().reset(),
            icon: const Icon(Icons.refresh),
            label: const Text('Restablecer'),
          ),
        ),
        const SizedBox(width: 16),

        // Botón de Incrementar
        Expanded(
          child: FilledButton.icon(
            onPressed: () => context.read<CounterCubit>().increment(),
            icon: const Icon(Icons.add),
            label: const Text('Incrementar'),
          ),
        ),
      ],
    );
  }
}
