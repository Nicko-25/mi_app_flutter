import 'package:clean_login_app/app/pages/login/login_presenter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/flutter_clean_architecture.dart';
import 'package:clean_login_app/di/injection_container.dart';

class LoginController extends Controller {
  final LoginPresenter presenter;

  String username = '';
  String password = '';
  
  // Usaremos esta única variable para la navegación segura
  BuildContext? _navigationContext;

  LoginController() : presenter = LoginPresenter(sl());


//Conecta el presenter con el controlador y define los callbacks para manejar los resultados del login.
  @override
  void initListeners() {
    presenter.loginOnNext = (user) {
      print("Usuario detectado: ${user.primerNombre}");
    };

    presenter.loginOnComplete = (String message) {
      print("Login completo: $message");
      
      // NAVEGACIÓN INFALIBLE
      if (_navigationContext != null && _navigationContext!.mounted) {
        Navigator.of(_navigationContext!).pushReplacementNamed("/dashboard");
      } else {
        print("Error: No se pudo capturar el contexto del botón.");
      }
    };

    presenter.loginOnError = (e) {
      print("Error en login: $e");
      refreshUI();
    };
  }

  void onUsernameChanged(String value) => username = value;
  void onPasswordChanged(String value) => password = value;

  // Ahora el método login recibe el contexto del botón
  void login(BuildContext context) {
    _navigationContext = context; 
    if (username.isNotEmpty && password.isNotEmpty) {
      presenter.login(username, password);
    } else {
      print("Campos incompletos");
    }
  }
}