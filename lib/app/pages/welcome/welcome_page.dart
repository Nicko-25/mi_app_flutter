import 'package:clean_login_app/app/pages/register_user/register_user_page.dart';
import 'package:flutter/material.dart';

import '../login/login_page.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Usamos un Container con gradiente para el fondo oscuro
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1C2546), // Un azul muy oscuro/grisáceo
              Color(0xFF141821),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 50),

                // Logo y Texto "supre"
                Row(
                  children: [
                    Image.asset('assets/images/logo_completo.png', height: 60),
                    const SizedBox(width: 10),
                  ],
                ),

                const SizedBox(height: 60),

                // Título Principal
                RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                      height: 1.1,
                      color: Colors.white,
                    ),
                    children: [
                      TextSpan(text: 'Crecer\npara\nayudar a\n'),
                      TextSpan(
                        text: 'crecer',
                        style: TextStyle(
                          color: Color(0xFFF9A825),
                        ), // Color naranja
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // Subtítulo
                const Text(
                  'Motos con soluciones\nefectivas de crédito, que se\nadaptan a ti.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                    height: 1.4,
                  ),
                ),

                const Spacer(), // Empuja los botones hacia abajo
                // Botón "Ingresa" (Naranja)
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginPage()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF9A825),
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Ingresa',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                // Botón "Crear cuenta" (Oscuro)
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const RegisterUserPage(),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      backgroundColor: const Color(0xFF2D323E),
                      side: BorderSide.none,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      'Crear cuenta',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Footer links
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _FooterLink(text: 'Términos'),
                    _FooterLink(text: 'Privacidad'),
                    _FooterLink(text: 'Ayuda'),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String text;
  const _FooterLink({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(color: Colors.white38, fontSize: 13),
    );
  }
}
