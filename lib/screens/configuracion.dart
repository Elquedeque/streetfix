import 'package:flutter/material.dart';
import 'package:streetfix/screens/ayuda.dart';
import 'package:streetfix/screens/informacion.dart';
import 'package:streetfix/screens/micuenta.dart';

class ConfiguracionScreen extends StatelessWidget {
  const ConfiguracionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Color oscuro para los botones
    const Color buttonColor = Color(0xFF1B3A5E);

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        // Mismo fondo degradado que el Login
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFB3E5FC), Color(0xFF448AFF), Color(0xFF1565C0)],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. AppBar personalizada
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 5,
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new, size: 28),
                      onPressed: () {
                        // Lógica para volver atrás
                        Navigator.of(context).pop();
                      },
                    ),
                    const Text(
                      "Configuración",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // 2. Tarjeta principal
              Expanded(
                child: Container(
                  margin: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 40),

                      // Botón Cuenta
                      _buildConfigButton(
                        context: context,
                        text: "Cuenta",
                        icon: Icons.manage_accounts, // Icono similar
                        color: buttonColor,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return MiCuentaScreen();
                              },
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 25),

                      // Botón ¿Quienes Somos?
                      _buildConfigButton(
                        context: context,
                        text: "¿Quienes Somos?",
                        color: buttonColor,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return InformacionScreen();
                              },
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 25),

                      // Botón Ayuda
                      _buildConfigButton(
                        context: context,
                        text: "Ayuda",
                        icon: Icons.question_mark_rounded,
                        color: buttonColor,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return AyudaScreen();
                              },
                            ),
                          );
                        },
                      ),

                      const Spacer(),
                      Image.asset('assets/mascota.png', width: 200),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- Widget de Ayuda para crear los botones ---
  Widget _buildConfigButton({
    required BuildContext context,
    required String text,
    required Color color,
    required VoidCallback onTap,
    IconData? icon, // El icono es opcional
  }) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        onPressed: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 28),
              const SizedBox(width: 10),
            ],
            Text(
              text,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
