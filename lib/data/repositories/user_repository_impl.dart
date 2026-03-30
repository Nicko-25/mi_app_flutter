import 'package:clean_login_app/data/datasources/fake_database.dart';

import '../../domain/entities/user.dart';
import '../../domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  @override
  Future<User> login(String correo, String password) async {
    try {
      final user = FakeDatabase.users.firstWhere(
        (user) => user.correo == correo && user.contrasena == password,
      );
      return user;
    } catch (e) {
      throw Exception("Credenciales inválidas");
    }
  }
}
