import 'package:flutter/material.dart';
import '../atomos/campos_texto_personalizado.dart';
import '../atomos/selector_personalizado.dart';
import '../atomos/boton_personalizado.dart';
import '../atomos/checkbox_personalizado.dart';
import '../atomos/texto_etiqueta.dart';

class FormularioLavado extends StatefulWidget {
  final TextEditingController nombreCtrl;
  final Function(String?) onVehiculoChanged;
  final Function(String?) onLavadoChanged;
  final Function(String?) onAdicionalChanged;
  final String? vehiculoSeleccionado;
  final String? lavadoSeleccionado;
  final String? adicionalSeleccionado;
  final VoidCallback alProcesar;

  const FormularioLavado({
    super.key,
    required this.nombreCtrl,
    required this.onVehiculoChanged,
    required this.onLavadoChanged,
    required this.onAdicionalChanged,
    this.vehiculoSeleccionado,
    this.lavadoSeleccionado,
    this.adicionalSeleccionado,
    required this.alProcesar,
  });

  @override
  State<FormularioLavado> createState() => _FormularioLavadoState();
}

class _FormularioLavadoState extends State<FormularioLavado> {
  void _toggleServicio(String servicio, bool? seleccionado) {
    String actual = widget.adicionalSeleccionado ?? "";
    List<String> servicios = actual.split(', ').where((e) => e.isNotEmpty).toList();

    if (seleccionado == true) {
      if (!servicios.contains(servicio)) servicios.add(servicio);
    } else {
      servicios.remove(servicio);
    }

    widget.onAdicionalChanged(servicios.isEmpty ? null : servicios.join(', '));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CampoTextoPersonalizado(
          etiqueta: 'Nombre del cliente',
          icono: Icons.person,
          controlador: widget.nombreCtrl,
        ),
        const SizedBox(height: 16),
        SelectorPersonalizado(
          etiqueta: 'Tipo de vehículo',
          valor: widget.vehiculoSeleccionado,
          opciones: const ['auto', 'camioneta', 'moto'],
          alCambiar: widget.onVehiculoChanged,
        ),
        const SizedBox(height: 16),
        SelectorPersonalizado(
          etiqueta: 'Tipo de lavado',
          valor: widget.lavadoSeleccionado,
          opciones: const ['basico', 'completo', 'premium'],
          alCambiar: widget.onLavadoChanged,
        ),
        const SizedBox(height: 16),
        const TextoEtiqueta(texto: 'Servicios adicionales (opcionales):'),
        CheckboxPersonalizado(
          etiqueta: 'Encerado',
          valor: widget.adicionalSeleccionado?.contains('encerado') ?? false,
          alCambiar: (val) => _toggleServicio('encerado', val),
        ),
        CheckboxPersonalizado(
          etiqueta: 'Aspirado',
          valor: widget.adicionalSeleccionado?.contains('aspirado') ?? false,
          alCambiar: (val) => _toggleServicio('aspirado', val),
        ),
        const SizedBox(height: 24),
        BotonPersonalizado(
          texto: 'Generar Nota de Venta',
          alPresionar: widget.alProcesar,
        ),
      ],
    );
  }
}
