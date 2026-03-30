import 'package:clean_login_app/domain/entities/user.dart';

abstract class RegisterUserRepository {
  Future<void> registerUser(User user);
}
