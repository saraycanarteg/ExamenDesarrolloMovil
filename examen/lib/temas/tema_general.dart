import 'package:flutter/material.dart';
import 'esquema_color.dart';
import 'tipografia.dart';
import 'tema_botones.dart';
import 'tema_appbar.dart';
import 'tema_formularios.dart';

class TemaGeneral {
  static ThemeData get claro => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.light(
      primary:        ColoresApp.primario,
      onPrimary:      ColoresApp.textoClaro,
      secondary:      ColoresApp.secundario,
      onSecondary:    ColoresApp.textoOscuro,
      surface:        ColoresApp.fondo,
      onSurface:      ColoresApp.textoOscuro,
      surfaceContainerHighest: ColoresApp.fondoSuave,
      error:          ColoresApp.error,
      onError:        ColoresApp.textoClaro,
      outline:        ColoresApp.secundario,
    ),
    scaffoldBackgroundColor: ColoresApp.fondo,
    textTheme:             TipografiaApp.texto,
    appBarTheme:           TemaAppbar.estilo,
    elevatedButtonTheme:   TemaBotones.botonPrincipal,
    outlinedButtonTheme:   TemaBotones.botonSecundario,
    textButtonTheme:       TemaBotones.botonTexto,
    inputDecorationTheme:  TemaFormularios.camposTexto,

    cardTheme: CardThemeData(
      color: ColoresApp.fondo,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: ColoresApp.acento, width: 1),
      ),
      margin: EdgeInsets.zero,
    ),

    dividerTheme: const DividerThemeData(
      color: ColoresApp.acento,
      thickness: 1,
      space: 1,
    ),

    snackBarTheme: SnackBarThemeData(
      backgroundColor: ColoresApp.textoOscuro,
      contentTextStyle: const TextStyle(
        color: ColoresApp.textoClaro,
        fontSize: 14,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      behavior: SnackBarBehavior.floating,
    ),
  );
}