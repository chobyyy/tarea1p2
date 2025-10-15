import 'package:equatable/equatable.dart';

/// Representa el estado del contador en la UI.
///
/// Hereda de [Equatable] para permitir una comparación de igualdad basada en valores,
/// lo que optimiza las reconstrucciones del widget al evitar actualizaciones cuando
/// el estado no ha cambiado realmente.
class CounterState extends Equatable {
  /// El valor actual del contador.
  final int counterValue;

  /// Constructor para el estado del contador.
  const CounterState({required this.counterValue});

  /// La lista de propiedades que [Equatable] usará para las comparaciones de igualdad.
  @override
  List<Object> get props => [counterValue];
}
