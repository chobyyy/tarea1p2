import 'package:flutter/material.dart';

/// Este archivo define los estilos de texto personalizados para la aplicación.
/// Aislar los estilos de texto aquí permite una fácil reutilización y mantenimiento
/// a través de toda la aplicación, asegurando una tipografía consistente.

class TextStyles {
  const TextStyles._(); // Constructor privado para prevenir instanciación.

  /// Estilo para el número grande del contador.
  static const TextStyle counterNumber = TextStyle(
    fontSize: 80,
    fontWeight: FontWeight.bold,
    color: Colors.black87,
  );

  /// Estilo para la etiqueta descriptiva debajo del número del contador (ej. "clicks").
  static const TextStyle counterLabel = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.normal,
    color: Colors.black54,
  );
}
