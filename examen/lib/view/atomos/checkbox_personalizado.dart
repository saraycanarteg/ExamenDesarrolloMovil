import 'package:flutter/material.dart';

class CheckboxPersonalizado extends StatelessWidget {
  final String etiqueta;
  final bool valor;
  final ValueChanged<bool?> alCambiar;

  const CheckboxPersonalizado({
    super.key,
    required this.etiqueta,
    required this.valor,
    required this.alCambiar,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: valor,
          onChanged: alCambiar,
        ),
        Text(etiqueta),
      ],
    );
  }
}
