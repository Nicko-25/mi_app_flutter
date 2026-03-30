import 'package:clean_login_app/domain/entities/user.dart';
import 'package:clean_login_app/domain/repositories/user_repository.dart';
import 'package:clean_login_app/domain/usecases/login_usecase.dart';
import 'package:flutter_clean_architecture/flutter_clean_architecture.dart';


class LoginPresenter extends Presenter {
  late Function(User) loginOnNext;
  late Function(String) loginOnComplete;
  late Function(Object e) loginOnError;

  final LoginUseCase loginUseCase;

  LoginPresenter(UserRepository userRepository)
    : loginUseCase = LoginUseCase(userRepository);

  void login(String username, String password) {
    loginUseCase.execute(
      _LoginUseCaseObserver(this),
      LoginParams(username, password),
    );
  }

  @override
  // Es importante liberar los recursos del UseCase para evitar fugas de memoria
  void dispose() {
    loginUseCase.dispose();
  }
}

class _LoginUseCaseObserver extends Observer<User> {
  final LoginPresenter presenter;

  _LoginUseCaseObserver(this.presenter);

  @override
  void onNext(User? user) {
    if (user != null) {
      presenter.loginOnNext(user);
    }
  }

  @override
  void onComplete() {
    presenter.loginOnComplete('mensaje personalizado xdxd');
  }

  @override
  void onError(e) {
    presenter.loginOnError(e);
  }
}
