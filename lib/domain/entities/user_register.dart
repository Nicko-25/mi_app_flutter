class RegisterUserParams {
  final String tipoIdentificacion;
  final String primerNombre;
  final String? segundoNombre;
  final String primerApellido;
  final String? segundoApellido;
  final String celular;
  final String correo;
  final String password;
  final String repeatPassword;

  RegisterUserParams({
    required this.tipoIdentificacion,
    required this.primerNombre,
    this.segundoNombre,
    required this.primerApellido,
    this.segundoApellido,
    required this.celular,
    required this.correo,
    required this.password,
    required this.repeatPassword,
  });
}