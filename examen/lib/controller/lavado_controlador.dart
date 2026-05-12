import '../model/servicio_lavado_modelo.dart';

class LavadoControlador {
  static String? validar({
    required String nombre,
    required String vehiculo,
    required String lavado,
  }) {
    if (nombre.trim().isEmpty) {
      return "El nombre del cliente es obligatorio";
    }
    if (vehiculo.trim().isEmpty) {
      return "Seleccione un tipo de vehículo";
    }
    if (lavado.trim().isEmpty) {
      return "Seleccione un tipo de lavado";
    }
    return null;
  }

  static ServicioLavadoModelo calcular(
    String nombre,
    String vehiculo,
    String lavado,
    String? adicional,
  ) {
    return ServicioLavadoModelo(
      nombreCliente: nombre,
      tipoVehiculo: vehiculo,
      tipoLavado: lavado,
      servicioAdicional: adicional,
    );
  }
}
