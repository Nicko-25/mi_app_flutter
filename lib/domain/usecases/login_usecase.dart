import 'dart:async';

import 'package:clean_login_app/domain/entities/user.dart';
import 'package:clean_login_app/domain/repositories/user_repository.dart';
import 'package:flutter_clean_architecture/flutter_clean_architecture.dart';

class LoginUseCase extends UseCase<User, LoginParams> {
  final UserRepository repository;

  LoginUseCase(this.repository);

  @override
  Future<Stream<User>> buildUseCaseStream(LoginParams? params) async {
    final controller = StreamController<User>(); // Manipular datos del stream
    try {
      final user = await repository.login(params!.username, params.password);
      controller.add(user);
      controller.close(); // Cerrar el stream después de agregar el usuario
    } catch (e) {
      controller.addError(e); // 
    }
    return controller.stream;
  }
}

class LoginParams {
  final String username;
  final String password;

  LoginParams(this.username, this.password);
}
