class SeguridadInstalacionModel {
  final String nombre;
  final String grado;
  final String dependencia;
  final String dependenciaInterna;
  final String cargo;
  final String telefono;
  final String cedula;
  final String estado;

  final String direccion;
  final String licencia;
  final String fechaLlegada;

  SeguridadInstalacionModel({
    required this.nombre,
    required this.grado,
    required this.dependencia,
    required this.dependenciaInterna,
    required this.cargo,
    required this.telefono,
    required this.cedula,
    required this.estado,
    required this.direccion,
    required this.licencia,
    required this.fechaLlegada,
  });

  factory SeguridadInstalacionModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return SeguridadInstalacionModel(
      nombre: json['nombre'] ?? '',
      grado: json['grado'] ?? '',
      dependencia: json['dependencia'] ?? '',
      dependenciaInterna: json['dependencia_interna'] ?? '',
      cargo: json['cargo'] ?? '',
      telefono: json['telefono'] ?? '',
      cedula: json['cedula'] ?? '',
      estado: json['estado'] ?? '',
      direccion: json['direccion'] ?? '',
      licencia: json['licencia'] ?? '',
      fechaLlegada: json['fecha_llegada'] ?? '',
    );
  }
}
