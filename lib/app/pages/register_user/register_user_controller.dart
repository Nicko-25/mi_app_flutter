import 'package:clean_login_app/app/pages/register_user/register_user_presenter.dart';
import 'package:clean_login_app/di/injection_container.dart';
import 'package:clean_login_app/domain/entities/user_register.dart';
import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/flutter_clean_architecture.dart';

class RegisterUserController extends Controller {
  final RegisterUserPresenter _presenter;

  //Inputs
  final tipoIdentificacionController = TextEditingController();
  final primerNombreController = TextEditingController();
  final segundoNombreController = TextEditingController();
  final primerApellidoController = TextEditingController();
  final segundoApellidoController = TextEditingController();
  final celularController = TextEditingController();
  final correoController = TextEditingController();
  final passwordController = TextEditingController();
  final repeatPasswordController = TextEditingController();

  bool isLoading = false;
  String errorMessage = '';

    RegisterUserController()
      : _presenter = RegisterUserPresenter(sl()) {
    initListeners();
  }
  void initListeners() {
    _presenter.onRegisterSuccess = () {
      isLoading = false;
      errorMessage = '';
      refreshUI();
    };

    _presenter.onRegisterError = (error) {
      isLoading = false;
      errorMessage = error.toString();
      refreshUI();
    };
  }

  void registerUser() {
    isLoading = true;
    errorMessage = '';
    refreshUI();

    final params = RegisterUserParams(
      tipoIdentificacion: tipoIdentificacionController.text,
      primerNombre: primerNombreController.text,
      segundoNombre: segundoNombreController.text.isEmpty
          ? ''
          : segundoNombreController.text,
      primerApellido: primerApellidoController.text,
      segundoApellido: segundoApellidoController.text.isEmpty
          ? ''
          : segundoApellidoController.text,
      celular: celularController.text,
      correo: correoController.text,
      password: passwordController.text,
      repeatPassword: repeatPasswordController.text,
    );

    _presenter.registerUser(params);
  }

  void disposeControllers() {
    tipoIdentificacionController.dispose();
    primerNombreController.dispose();
    segundoNombreController.dispose();
    primerApellidoController.dispose();
    segundoApellidoController.dispose();
    celularController.dispose();
    correoController.dispose();
    passwordController.dispose();
    repeatPasswordController.dispose();
    _presenter.dispose();
  }
}
