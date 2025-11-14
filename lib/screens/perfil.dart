import 'package:flutter/material.dart';
import 'package:streetfix/screens/ayuda.dart';
import 'package:streetfix/screens/micuenta.dart';

class MiPerfilScreen extends StatelessWidget {
  const MiPerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFB3E5FC), Color(0xFF448AFF), Color(0xFF1565C0)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // 1. AppBar personalizada
              _buildCustomAppBar(context),

              // 2. Logo principal (fuera de la tarjeta)
              Image.asset('assets/mascota.png', width: 120),

              const SizedBox(height: 20),

              // 3. Tarjeta de perfil
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 25),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 30,
                  ),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Sección superior del perfil
                      Column(
                        children: [
                          // Imagen de perfil (placeholder)
                          const Icon(
                            Icons.account_circle,
                            size: 100,
                            color: Colors.black54,
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            "Usuario",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 25),
                          // Contadores de reportes
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildReportCounter("Reportes Rapidos", "2"),
                              _buildReportCounter("Reportes Avanzados", "1"),
                            ],
                          ),
                        ],
                      ),

                      // Sección inferior (botones)
                      Column(
                        children: [
                          const Text(
                            "Opciones de tu Cuenta",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          _buildButton(
                            label: "Cuenta",
                            onPressed: () {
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
                          const SizedBox(height: 20),
                          const Text(
                            "¿Se presento algun Problema?",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          _buildButton(
                            label: "Ayuda",
                            onPressed: () {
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
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30), // Espacio al final
            ],
          ),
        ),
      ),
    );
  }

  // --- Widgets de Ayuda ---

  Widget _buildCustomAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, size: 28),
            onPressed: () => Navigator.of(context).pop(),
          ),
          const Text(
            "Mi Perfil",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  // Widget para los contadores
  Widget _buildReportCounter(String label, String count) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(
          count,
          style: const TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  // Widget para los botones
  Widget _buildButton({
    required String label,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: 250, // Ancho fijo para los botones
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF0D47A1), // Azul oscuro
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          label,
          style: const TextStyle(fontSize: 18, color: Colors.white),
        ),
      ),
    );
  }
}
