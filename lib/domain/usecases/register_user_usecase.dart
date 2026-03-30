import 'dart:async';

import 'package:clean_login_app/domain/entities/user.dart';
import 'package:clean_login_app/domain/entities/user_register.dart';
import 'package:clean_login_app/domain/repositories/register_user_repository.dart';
import 'package:flutter_clean_architecture/flutter_clean_architecture.dart';

class RegisterUserUseCase extends UseCase<void, RegisterUserParams> {
  final RegisterUserRepository repository;

  RegisterUserUseCase(this.repository);

  @override
  Future<Stream<void>> buildUseCaseStream(RegisterUserParams? params) async {
    final controller = StreamController<void>();

    try {
      //validacion
      if (params?.password != params?.repeatPassword) {
        throw Exception('Las contraseñas no coinciden');
      }
      final user = User(
        tipoIdentificacion: params!.tipoIdentificacion,
        primerNombre: params.primerNombre,
        segundoNombre: params.segundoNombre,
        primerApellido: params.primerApellido,
        segundoApellido: params.segundoApellido,
        correo: params.correo,
        telefono: params.celular,
        contrasena: params.password,
      );

      await repository.registerUser(user);
      controller.add(null); // Indica que la operación fue exitosa
      controller.close();
    } catch (e) {
      controller.addError(e); // Propaga el error al controlador
    }

    return controller.stream;
  }
}
