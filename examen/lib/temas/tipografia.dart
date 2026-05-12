import 'package:flutter/material.dart';
import 'esquema_color.dart';

class TipografiaApp {
  static const TextTheme texto = TextTheme(
    // títulos de pantalla
    displayLarge: TextStyle(
      fontSize: 30,
      fontWeight: FontWeight.w800,
      color: ColoresApp.textoOscuro,
      letterSpacing: -0.5,
    ),
    // subtitulos
    titleLarge: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.w700,
      color: ColoresApp.textoOscuro,
      letterSpacing: -0.3,
    ),
    titleMedium: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: ColoresApp.textoOscuro,
    ),
    // cuerpo texto
    bodyLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: ColoresApp.textoOscuro,
    ),
    // cuerpo secundario
    bodyMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: ColoresApp.textoMedio,
    ),
    // etiquetas
    labelLarge: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: ColoresApp.textoOscuro,
      letterSpacing: 0.2,
    ),
    labelSmall: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      color: ColoresApp.textoMedio,
      letterSpacing: 0.3,
    ),
  );
}