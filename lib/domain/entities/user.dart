class User {
  final String tipoIdentificacion;
  final String primerNombre;
  final String? segundoNombre;
  final String primerApellido;
  final String? segundoApellido;
  final String correo;
  final String telefono;
  final String contrasena;

  User({
    required this.tipoIdentificacion,
    required this.primerNombre,
    this.segundoNombre,
    required this.primerApellido,
    this.segundoApellido,
    required this.correo,
    required this.telefono,
    required this.contrasena,
  });
}
