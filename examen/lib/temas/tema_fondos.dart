import 'package:flutter/material.dart';
import 'esquema_color.dart';

class FondoApp {
  static const BoxDecoration fondoPantalla = BoxDecoration(
    color: ColoresApp.fondo,
  );

  static const BoxDecoration fondoLogin = BoxDecoration(
    color: ColoresApp.fondo,
  );

  static BoxDecoration tarjeta({double radio = 20}) => BoxDecoration(
    color: ColoresApp.fondo,
    borderRadius: BorderRadius.circular(radio),
    boxShadow: [
      BoxShadow(
        color: ColoresApp.fondoSuave.withOpacity(0.25),
        blurRadius: 24,
        offset: const Offset(0, 8),
      ),
    ],
  );

  static BoxDecoration get chip => BoxDecoration(
    color: ColoresApp.acento,
    borderRadius: BorderRadius.circular(50),
  );
}