import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/counter_cubit.dart';
import '../cubit/counter_state.dart';
import '../widgets/counter_label.dart';
import '../widgets/counter_value.dart';
import '../widgets/counter_controls.dart';

/// La vista principal que muestra la UI del contador.
/// Es un widget sin estado que se reconstruye a sí mismo en respuesta a los
/// cambios de estado del [CounterCubit].
class CounterView extends StatelessWidget {
  const CounterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.asset(
          'assets/icons/icons8-contador-50.png',
          height: 40,
        ),
        centerTitle: true,
      ),
      body: Center(
        child: BlocBuilder<CounterCubit, CounterState>(
          builder: (context, state) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                CounterValue(count: state.counterValue),
                CounterLabel(count: state.counterValue),
              ],
            );
          },
        ),
      ),
      floatingActionButton: const CounterControls(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
