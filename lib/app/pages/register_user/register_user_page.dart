import 'package:clean_login_app/app/pages/register_user/register_user_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/flutter_clean_architecture.dart';

class RegisterUserPage extends StatefulWidget {
  const RegisterUserPage({Key? key}) : super(key: key);

  @override
  _RegisterUserPageState createState() => _RegisterUserPageState();
}

class _RegisterUserPageState extends State<RegisterUserPage> {
  final RegisterUserController controller = RegisterUserController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registrar Usuario')),
      body: ControlledWidgetBuilder<RegisterUserController>(
        builder: (context, _) {
          return Stack(
            children: [
              _buildForm(),
              if (controller.isLoading)
                const Center(child: CircularProgressIndicator()),
            ],
          );
        },
      ),
    );
  }

  Widget _buildForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            controller: controller.tipoIdentificacionController,
            decoration: const InputDecoration(
              labelText: "Tipo de identificación",
            ),
          ),
          TextField(
            controller: controller.primerNombreController,
            decoration: const InputDecoration(labelText: "Primer nombre"),
          ),
          TextField(
            controller: controller.segundoNombreController,
            decoration: const InputDecoration(labelText: "Segundo nombre"),
          ),
          TextField(
            controller: controller.primerApellidoController,
            decoration: const InputDecoration(labelText: "Primer apellido"),
          ),
          TextField(
            controller: controller.segundoApellidoController,
            decoration: const InputDecoration(labelText: "Segundo apellido"),
          ),
          TextField(
            controller: controller.celularController,
            decoration: const InputDecoration(labelText: "Celular"),
          ),
          TextField(
            controller: controller.correoController,
            decoration: const InputDecoration(labelText: "Correo"),
          ),
          TextField(
            controller: controller.passwordController,
            obscureText: true,
            decoration: const InputDecoration(labelText: "Contraseña"),
          ),
          TextField(
            controller: controller.repeatPasswordController,
            obscureText: true,
            decoration: const InputDecoration(labelText: "Repetir contraseña"),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: controller.registerUser,
            child: const Text("Registrar"),
          ),
          if (controller.errorMessage.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Text(
                controller.errorMessage,
                style: const TextStyle(color: Colors.red),
              ),
            ),
        ],
      ),
    );
  }
}
