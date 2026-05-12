import 'package:flutter/material.dart';

class TextoEtiqueta extends StatelessWidget {
  final String texto;
  final bool esTitulo;

  const TextoEtiqueta({
    super.key,
    required this.texto,
    this.esTitulo = false,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      texto,
      style: esTitulo
          ? Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)
          : Theme.of(context).textTheme.bodyLarge,
    );
  }
}
