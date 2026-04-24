import 'package:app_tarefas/navigation/navbar.dart';
import 'package:flutter/material.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => NavBar()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F1F1), // fundo suave
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Ícone com fundo arredondado
              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAD8D8),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.task_alt,
                  size: 50,
                  color: Color(0xFF6D4C41),
                ),
              ),

              const SizedBox(height: 30),

              // Título
              const Text(
                "Tarefas da Liza",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF3E2723),
                ),
              ),

              const SizedBox(height: 10),

              // Subtítulo
              const Text(
                "Organize sua rotina de forma simples",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),

              const SizedBox(height: 30),

              // Linha decorativa
              Container(
                height: 2,
                width: 80,
                decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              const SizedBox(height: 30),

              // Texto inferior
              const Text(
                "Preparando seu espaço...",
                style: TextStyle(fontSize: 13, color: Colors.black45),
              ),

              const SizedBox(height: 20),

              // Loading
              const CircularProgressIndicator(
                strokeWidth: 2,
                color: Color(0xFFBCAAA4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
