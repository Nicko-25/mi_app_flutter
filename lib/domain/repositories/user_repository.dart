import '../entities/user.dart';

abstract class UserRepository {
  Future<User> login(String correo, String contrasena);
}