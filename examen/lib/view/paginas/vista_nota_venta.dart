import 'package:flutter/material.dart';
import '../../model/servicio_lavado_modelo.dart';
import '../moleculas/resumen_nota_venta.dart';
import '../atomos/boton_personalizado.dart';

class VistaNotaVenta extends StatelessWidget {
  const VistaNotaVenta({super.key});

  @override
  Widget build(BuildContext context) {
    // Obtener los argumentos enviados por la ruta
    final ServicioLavadoModelo? modelo =
        ModalRoute.of(context)!.settings.arguments as ServicioLavadoModelo?;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nota de Venta'),
      ),
      body: modelo == null
          ? const Center(child: Text('No hay datos disponibles'))
          : Column(
              children: [
                ResumenNotaVenta(modelo: modelo),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: SizedBox(
                    width: double.infinity,
                    child: BotonPersonalizado(
                      texto: 'Nueva Venta',
                      alPresionar: () {
                        Navigator.pushNamedAndRemoveUntil(
                            context, '/lavado', (route) => false);
                      },
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
