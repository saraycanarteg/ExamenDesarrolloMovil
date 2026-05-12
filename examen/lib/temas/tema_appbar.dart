import 'package:flutter/material.dart';
import 'esquema_color.dart';

class TemaAppbar {
  static AppBarTheme get estilo => AppBarTheme(
    backgroundColor: ColoresApp.primario,
    foregroundColor: ColoresApp.fondo,
    centerTitle: true,
    elevation: 0,
    scrolledUnderElevation: 1,
    shadowColor: ColoresApp.secundario.withOpacity(0.3),
    surfaceTintColor: Colors.transparent,
    titleTextStyle: const TextStyle(
      fontWeight: FontWeight.w700,
      fontSize: 18,
      letterSpacing: 0.2,
      color: ColoresApp.fondo,
    ),
    iconTheme: const IconThemeData(
      color: ColoresApp.fondo,
      size: 22,
    ),
  );
}