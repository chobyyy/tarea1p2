import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter_state.dart';

/// Gestiona el estado del contador, incluyendo la lógica para incrementar y restablecer.
///
/// Extiende [Cubit] y emite objetos [CounterState] para notificar a la UI sobre los cambios.
class CounterCubit extends Cubit<CounterState> {
  /// Inicializa el Cubit con un estado inicial donde el contador es 0.
  CounterCubit() : super(const CounterState(counterValue: 0));

  /// Incrementa el valor del contador y emite un nuevo estado.
  void increment() {
    emit(CounterState(counterValue: state.counterValue + 1));
  }

  /// Decrementa el valor del contador si es mayor que 0 y emite un nuevo estado.
  void decrement() {
    if (state.counterValue > 0) {
      emit(CounterState(counterValue: state.counterValue - 1));
    }
  }

  /// Restablece el valor del contador a 0 y emite un nuevo estado.
  void reset() {
    emit(const CounterState(counterValue: 0));
  }
}
