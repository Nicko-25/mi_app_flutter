import 'package:clean_login_app/data/datasources/fake_database.dart';
import 'package:clean_login_app/domain/entities/user.dart';
import 'package:clean_login_app/domain/repositories/register_user_repository.dart';

class RegisterUserRepositoryImpl implements RegisterUserRepository {
  @override
  Future<void> registerUser(User user) async {
    FakeDatabase.users.add(user);
  }
}
