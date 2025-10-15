import 'package:flutter/material.dart';
import 'button_styles.dart';

/// Este es el archivo principal para el tema de la aplicación.
/// Implementa Material Design 3 y agrega las configuraciones de estilo
/// para componentes específicos como botones. También establece el esquema
/// de colores de la aplicación.
/// La clase `AppTheme` encapsula la configuración del tema para mantener el
/// código organizado y fácil de mantener.

class AppTheme {
  const AppTheme._(); // Constructor privado para prevenir instanciación.

  static const Color _primaryColor = Color(0xFF4A90E2);

  /// Retorna el tema principal de la aplicación.
  static ThemeData getTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _primaryColor,
        brightness: Brightness.light,
      ),
      iconButtonTheme: iconButtonTheme,
      floatingActionButtonTheme: floatingActionButtonTheme,
    );
  }
}
