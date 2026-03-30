import 'package:clean_login_app/app/pages/login/login_presenter.dart';
import 'package:clean_login_app/app/pages/register_user/register_user_presenter.dart';
import 'package:clean_login_app/data/repositories/register_user_repository_impl.dart';
import 'package:clean_login_app/domain/repositories/register_user_repository.dart';
import 'package:clean_login_app/domain/usecases/login_usecase.dart';
import 'package:clean_login_app/domain/usecases/register_user_usecase.dart';
import 'package:get_it/get_it.dart';

import '../data/repositories/user_repository_impl.dart';
import '../domain/repositories/user_repository.dart';

// Configuración de GetIt para inyección de dependencias
// Registra tus dependencias aquí para que puedan ser inyectadas en tus controladores, presentadores, etc.

final sl = GetIt.instance;

Future<void> init() async {
  /// Repositories
  sl.registerLazySingleton<UserRepository>(() => UserRepositoryImpl());
  sl.registerLazySingleton<RegisterUserRepository>(
    () => RegisterUserRepositoryImpl(),
  );

  // uses case
  sl.registerLazySingleton(() => RegisterUserUseCase(sl()));
  sl.registerLazySingleton(() => LoginUseCase(sl()));

  // Presenters
  sl.registerFactory(() => RegisterUserPresenter(sl()));
  sl.registerFactory(() => LoginPresenter(sl()));
}
