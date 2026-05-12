import 'package:flutter/material.dart';
import 'temas/index.dart';
import 'view/paginas/vista_lavado.dart';
import 'view/paginas/vista_nota_venta.dart';
import 'view/paginas/splash_screen.dart';

void main() {
  runApp(const AplicacionBase());
}

class AplicacionBase extends StatelessWidget {
  const AplicacionBase({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Servicio de Lavado',
      theme: TemaGeneral.claro,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/lavado': (context) => const VistaLavado(),
        '/notaVenta': (context) => const VistaNotaVenta(),
      },
    );
  }
}
