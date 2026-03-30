import 'dart:async';
import 'package:flutter/material.dart';
import '../welcome/welcome_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with TickerProviderStateMixin {
  bool _showIcon = false;
  bool _showText = false;
  bool _moveHorizontal = false;

  @override
  void initState() {
    super.initState();

    // Animación escalonada
    Timer(const Duration(milliseconds: 700), () => setState(() => _showIcon = true));
    Timer(const Duration(milliseconds: 1400), () => setState(() => _showText = true));
    Timer(const Duration(milliseconds: 2200), () => setState(() => _moveHorizontal = true));
    Timer(const Duration(milliseconds: 3400), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const WelcomePage()));
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Tamaños de tus imágenes
    const iconWidth = 80.0;
    const textWidth = 160.0;

    return Scaffold(
      backgroundColor: const Color(0xFF1F2A44),
      body: Stack(
        children: [
          // Icono
          AnimatedPositioned(
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeOut,
            bottom: _showIcon ? screenHeight / 2 - 50 : -120, // Subir al centro
            left: _moveHorizontal ? (screenWidth - iconWidth - textWidth) / 2 : screenWidth / 2 - iconWidth / 2,
            child: AnimatedOpacity(
              opacity: _showIcon ? 1 : 0,
              duration: const Duration(milliseconds: 800),
              child: Image.asset(
                'assets/images/logo_icon.png',
                width: iconWidth,
              ),
            ),
          ),

          // Texto del logo
          AnimatedPositioned(
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeOut,
            bottom: _showText ? screenHeight / 2 - 50 : -120,
            left: _moveHorizontal ? (screenWidth - iconWidth - textWidth) / 2 + iconWidth : screenWidth / 2 - textWidth / 2,
            child: AnimatedOpacity(
              opacity: _showText ? 1 : 0,
              duration: const Duration(milliseconds: 800),
              child: Image.asset(
                'assets/images/logo_text.png',
                width: textWidth,
              ),
            ),
          ),
        ],
      ),
    );
  }
}