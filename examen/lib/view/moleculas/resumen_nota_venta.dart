import 'package:flutter/material.dart';
import '../../model/servicio_lavado_modelo.dart';
import '../atomos/texto_etiqueta.dart';

class ResumenNotaVenta extends StatelessWidget {
  final ServicioLavadoModelo modelo;

  const ResumenNotaVenta({super.key, required this.modelo});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TextoEtiqueta(texto: 'RESUMEN DE VENTA', esTitulo: true),
            const Divider(),
            TextoEtiqueta(texto: 'Cliente: ${modelo.nombreCliente}'),
            TextoEtiqueta(texto: 'Vehículo: ${modelo.tipoVehiculo}'),
            TextoEtiqueta(texto: 'Lavado: ${modelo.tipoLavado}'),
            TextoEtiqueta(texto: 'Adicional: ${modelo.servicioAdicional ?? "Ninguno"}'),
            const Divider(),
            TextoEtiqueta(texto: 'Subtotal: \$${modelo.subtotal.toStringAsFixed(2)}'),
            TextoEtiqueta(texto: 'IVA (15%): \$${modelo.iva.toStringAsFixed(2)}'),
            const Divider(),
            TextoEtiqueta(
              texto: 'Total a Pagar: \$${modelo.total.toStringAsFixed(2)}',
              esTitulo: true,
            ),
          ],
        ),
      ),
    );
  }
}
