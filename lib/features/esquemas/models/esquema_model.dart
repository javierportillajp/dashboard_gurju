class EsquemaModel {
  final String dependenciaInterna;

  final String nombreCompleto;

  final String cedulaProtegido;

  final String cargo;

  final String tipoEsquema;

  final String fuerzaEfectiva;

  final String riesgo;

  final String cenir;

  final String temporalidad;

  final String telefonoPer;

  final String direccion;

  final String fechaNacimiento;

  final String fechaInicioEsquema;

  final String correo;

  final String grado;

  final String responsable;

  final String celularResponsable;

  EsquemaModel({
    required this.dependenciaInterna,
    required this.nombreCompleto,
    required this.cedulaProtegido,
    required this.cargo,
    required this.tipoEsquema,
    required this.fuerzaEfectiva,
    required this.riesgo,
    required this.cenir,
    required this.temporalidad,
    required this.telefonoPer,
    required this.direccion,
    required this.fechaNacimiento,
    required this.fechaInicioEsquema,
    required this.correo,
    required this.grado,
    required this.responsable,
    required this.celularResponsable,
  });

  factory EsquemaModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return EsquemaModel(
      dependenciaInterna: json['dependencia_interna'] ?? '',
      nombreCompleto: json['nombre_completo'] ?? '',
      cedulaProtegido: json['cedula_protegido'] ?? '',
      cargo: json['cargo'] ?? '',
      tipoEsquema: json['tipo_esquema'] ?? '',
      fuerzaEfectiva: json['fuerza_efectiva'] ?? '',
      riesgo: json['riesgo'] ?? '',
      cenir: json['cenir'] ?? '',
      temporalidad: json['temporalidad'] ?? '',
      telefonoPer: json['telefono_per'] ?? '',
      direccion: json['direccion'] ?? '',
      fechaNacimiento: json['fecha_nacimiento'] ?? '',
      fechaInicioEsquema: json['fecha_inicio_esquema'] ?? '',
      correo: json['correo'] ?? '',
      grado: json['grado'] ?? '',
      responsable: json['responsable'] ?? '',
      celularResponsable: json['celular_responsable'] ?? '',
    );
  }
}
