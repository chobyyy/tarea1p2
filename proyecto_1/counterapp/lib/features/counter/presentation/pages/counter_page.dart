import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/counter_cubit.dart';
import 'counter_view.dart';

/// La página del contador que actúa como punto de entrada para la funcionalidad del contador.
///
/// Su principal responsabilidad es crear y proporcionar el [CounterCubit] al árbol
/// de widgets para que [CounterView] y sus hijos puedan acceder a él.
class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterCubit(),
      child: const CounterView(),
    );
  }
}
