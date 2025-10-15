import 'package:flutter/material.dart';

/// Este archivo centraliza la configuración de los estilos de los botones.
/// Definir temas para widgets específicos como IconButton y FloatingActionButton
/// asegura que todos los botones en la app tengan una apariencia y comportamiento
/// consistentes, alineados con el diseño general.

const Color _primaryColor = Color(0xFF4A90E2);

/// Tema para los IconButtons de la aplicación.
const IconButtonThemeData iconButtonTheme = IconButtonThemeData(
  style: ButtonStyle(
    foregroundColor: MaterialStatePropertyAll(_primaryColor),
    iconSize: MaterialStatePropertyAll(32.0),
  ),
);

/// Tema para los FloatingActionButtons de la aplicación.
const FloatingActionButtonThemeData floatingActionButtonTheme = FloatingActionButtonThemeData(
  backgroundColor: _primaryColor,
  foregroundColor: Colors.white,
  elevation: 4.0,
  shape: CircleBorder(),
);
