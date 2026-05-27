class FuncionarioModel {

  final String cedula;
  final String grado;
  final String nombre;
  final String estado;
  final String fechaFinEstado;
  final String dependenciaInterna;
  final String dependencia;
  final String turnoDescanso;
  final String fechaLlegada;
  final String cargo;
  final String licencia;
  final String telefono;
  final String direccion;
  final String fechaFiscal;
  final String genero;

  FuncionarioModel({

    required this.cedula,
    required this.grado,
    required this.nombre,
    required this.estado,
    required this.fechaFinEstado,
    required this.dependenciaInterna,
    required this.dependencia,
    required this.turnoDescanso,
    required this.fechaLlegada,
    required this.cargo,
    required this.licencia,
    required this.telefono,
    required this.direccion,
    required this.fechaFiscal,
    required this.genero,
  });

  factory FuncionarioModel.fromJson(
    Map<String, dynamic> json,
  ) {

    return FuncionarioModel(

      cedula:
          json['cedula']?.toString() ?? '',

      grado:
          json['grado']?.toString() ?? '',

      nombre:
          json['nombre']?.toString() ?? '',

      estado:
          json['estado']?.toString() ?? '',

      fechaFinEstado:
          json['fecha fin estado']
                  ?.toString() ??
              '',

      dependenciaInterna:
          json['dependencia interna']
                  ?.toString() ??
              '',

      dependencia:
          json['dependencia']
                  ?.toString() ??
              '',

      turnoDescanso:
          json['turno de descanso']
                  ?.toString() ??
              '',

      fechaLlegada:
          json['fecha de llegada']
                  ?.toString() ??
              '',

      cargo:
          json['cargo']?.toString() ?? '',

      licencia:
          json['licencia']
                  ?.toString() ??
              '',

      telefono:
          json['telefono']
                  ?.toString() ??
              '',

      direccion:
          json['direccion']
                  ?.toString() ??
              '',

      fechaFiscal:
          json['fecha fiscal']
                  ?.toString() ??
              '',

      genero:
          json['genero']
                  ?.toString() ??
              '',
    );
  }
}