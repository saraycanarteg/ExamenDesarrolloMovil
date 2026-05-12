class ServicioLavadoModelo {
  final String nombreCliente;
  final String tipoVehiculo;
  final String tipoLavado;
  final String? servicioAdicional;

  late final double subtotal;
  late final double iva;
  late final double total;

  ServicioLavadoModelo({
    required this.nombreCliente,
    required this.tipoVehiculo,
    required this.tipoLavado,
    this.servicioAdicional,
  })

  {
    subtotal = _calcularSubtotal();
    iva = subtotal * 0.15;
    total = subtotal + iva;
  }

  double _calcularSubtotal() {
    double pVehiculo = 0.0;
    switch (tipoVehiculo.toLowerCase()) {
      case "auto": pVehiculo = 8.0; break;
      case "camioneta": pVehiculo = 12.0; break;
      case "moto": pVehiculo = 5.0; break;
    }

    double pLavado = 0.0;
    switch (tipoLavado.toLowerCase()) {
      case "basico": pLavado = 7.0; break;
      case "completo": pLavado = 10.0; break;
      case "premium": pLavado = 14.5; break;
    }

    double pAdicional = 0.0;
    if (servicioAdicional != null) {
      String aux = servicioAdicional!.toLowerCase();
      if (aux.contains("encerado")) pAdicional += 6.4;
      if (aux.contains("aspirado")) pAdicional += 5.2;
    }

    return pVehiculo + pLavado + pAdicional;
  }
}
