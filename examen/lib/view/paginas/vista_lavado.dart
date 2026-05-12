import 'package:flutter/material.dart';
import '../../controller/lavado_controlador.dart';
import '../../model/servicio_lavado_modelo.dart';
import '../moleculas/formulario_lavado.dart';

class VistaLavado extends StatefulWidget {
  const VistaLavado({super.key});

  @override
  State<VistaLavado> createState() => _VistaLavadoState();
}

class _VistaLavadoState extends State<VistaLavado> {
  final TextEditingController _nombreCtrl = TextEditingController();
  String? _vehiculoSeleccionado;
  String? _lavadoSeleccionado;
  String? _adicionalSeleccionado;

  void _procesar() {
    String? error = LavadoControlador.validar(
      nombre: _nombreCtrl.text,
      vehiculo: _vehiculoSeleccionado ?? "",
      lavado: _lavadoSeleccionado ?? "",
    );

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error)),
      );
      return;
    }

    ServicioLavadoModelo modelo = LavadoControlador.calcular(
      _nombreCtrl.text,
      _vehiculoSeleccionado!,
      _lavadoSeleccionado!,
      _adicionalSeleccionado,
    );

    Navigator.pushNamed(context, '/notaVenta', arguments: modelo);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Servicio de Lavado'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: FormularioLavado(
          nombreCtrl: _nombreCtrl,
          vehiculoSeleccionado: _vehiculoSeleccionado,
          lavadoSeleccionado: _lavadoSeleccionado,
          adicionalSeleccionado: _adicionalSeleccionado,
          onVehiculoChanged: (val) => setState(() => _vehiculoSeleccionado = val),
          onLavadoChanged: (val) => setState(() => _lavadoSeleccionado = val),
          onAdicionalChanged: (val) => setState(() => _adicionalSeleccionado = val),
          alProcesar: _procesar,
        ),
      ),
    );
  }
}
