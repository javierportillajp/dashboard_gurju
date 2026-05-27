class ParteModel {
  final String fecha;

  final String fuerzaEfectiva;

  final Map<String, dynamic> novedades;

  final String totalNovedades;

  final String fuerzaDisponible;

  final Map<String, dynamic> medidasProteccion;

  final Map<String, dynamic> seguridadInstalaciones;

  ParteModel({
    required this.fecha,
    required this.fuerzaEfectiva,
    required this.novedades,
    required this.totalNovedades,
    required this.fuerzaDisponible,
    required this.medidasProteccion,
    required this.seguridadInstalaciones,
  });

  factory ParteModel.fromJson(Map<String, dynamic> json) {
    return ParteModel(
      fecha: json['fecha'] ?? '',
      fuerzaEfectiva: json['fuerza_efectiva'] ?? '',
      novedades: json['novedades'] ?? {},
      totalNovedades: json['total_novedades'] ?? '',
      fuerzaDisponible: json['fuerza_disponible'] ?? '',
      medidasProteccion: json['medidas_proteccion'] ?? {},
      seguridadInstalaciones: json['seguridad_instalaciones'] ?? {},
    );
  }
}
