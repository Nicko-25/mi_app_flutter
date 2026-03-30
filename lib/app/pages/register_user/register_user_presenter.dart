import 'package:clean_login_app/domain/entities/user_register.dart';
import 'package:clean_login_app/domain/usecases/register_user_usecase.dart';
import 'package:flutter_clean_architecture/flutter_clean_architecture.dart';

class RegisterUserPresenter extends Presenter {
  late Function onRegisterSuccess;
  late Function(String) onRegisterError;

  final RegisterUserUseCase _registerUserUseCase;

  RegisterUserPresenter(this._registerUserUseCase);

  void registerUser(RegisterUserParams params) {
    _registerUserUseCase.execute(_RegisterUserObserver(this), params);
  }

  @override
  void dispose() {
    _registerUserUseCase.dispose();
  }
}

class _RegisterUserObserver extends Observer<void> {
  final RegisterUserPresenter presenter;

  _RegisterUserObserver(this.presenter);

  @override
  void onComplete() {
    presenter.onRegisterSuccess();
  }

  @override
  void onError(e) {
    presenter.onRegisterError(e.toString());
  }

  @override
  void onNext(_) {}
}
