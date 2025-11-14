import 'package:flutter/material.dart';
import 'package:streetfix/screens/configuracion.dart';
import 'package:streetfix/screens/misreportes.dart';
import 'package:streetfix/screens/perfil.dart';
import 'package:streetfix/screens/reporteavanzado.dart';

class PrincipalScreen extends StatelessWidget {
  const PrincipalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // SECCIÓN DEL MAPA
          Expanded(
            flex: 6,
            child: Image.asset(
              'assets/map_image.png',
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Expanded(
            flex: 5,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color.fromARGB(255, 92, 191, 236),
                    Color.fromARGB(255, 174, 222, 245),
                    Color.fromARGB(255, 198, 224, 255),
                    Color.fromARGB(255, 198, 224, 255),
                    Color.fromARGB(255, 198, 224, 255),
                  ],
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  const Text(
                    "Principal",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 0, 0, 0),
                    ),
                  ),

                  // BOTONES DE NAVEGACIÓN
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildNavButton(
                        context: context,
                        icon: Image.asset(
                          'assets/reporte_avanzado.png',
                          width: 60,
                        ),
                        label: "Reporte Avanzado",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return ReporteAvanzadoScreen();
                              },
                            ),
                          );
                        },
                      ),

                      _buildNavButton(
                        context: context,
                        icon: Image.asset('assets/reporte.png', width: 60),
                        label: "Mis Reportes",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return MisReportesScreen();
                              },
                            ),
                          );
                        },
                      ),
                    ],
                  ),

                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return PrincipalScreen();
                          },
                        ),
                      );
                    },
                    customBorder: const CircleBorder(),
                    child: Container(
                      padding: const EdgeInsets.all(30),
                      decoration: BoxDecoration(
                        color: Colors.blue[600],
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Image.asset(
                        'assets/reporte_rapido.png',
                        color: Colors.white,
                        width: 100,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // INFERIOR
          Container(
            color: const Color(0xFF4A6FA5),
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.settings,
                    color: Colors.white,
                    size: 40,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return ConfiguracionScreen();
                        },
                      ),
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(
                    Icons.segment,
                    color: Colors.white,
                    size: 40,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return MiPerfilScreen();
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavButton({
    required BuildContext context,
    required Widget icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon,
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
