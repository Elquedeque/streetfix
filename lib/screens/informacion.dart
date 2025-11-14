import 'package:flutter/material.dart';

class InformacionScreen extends StatelessWidget {
  const InformacionScreen({super.key});

  // Textos de la pantalla
  final String misionTitulo = "Misión:";
  final String misionTexto =
      "Empoderar a los ciudadanos de Hermosillo mediante una plataforma accesible y eficiente que permita reportar problemas en la vía pública, fomentando la participación ciudadana y mejorando la respuesta de las autoridades ante daños en calles, señalización y seguridad urbana.";

  final String visionTitulo = "Visión:";
  final String visionTexto =
      "Ser la aplicación líder en México para la detección y reporte de problemas urbanos, creando ciudades más seguras, funcionales y colaborativas mediante tecnología y participación comunitaria.";

  final String objetivoTitulo = "Objetivo:";
  final String objetivoTexto =
      "Desarrollar una aplicación móvil intuitiva que facilite a los usuarios reportar el estado de las calles y situaciones de riesgo en tiempo real, conectando eficientemente a la comunidad con las autoridades responsables para lograr una mejora continua en la infraestructura urbana.";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        // Fondo degradado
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
                        Navigator.of(context).pop();
                      },
                    ),
                    const Text(
                      "Informacion",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // 2. Tarjeta de contenido
              Expanded(
                child: Container(
                  margin: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.85), // Tarjeta casi opaca
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        _buildInfoSection(
                          titulo: misionTitulo,
                          texto: misionTexto,
                        ),
                        const SizedBox(height: 30),
                        _buildInfoSection(
                          titulo: visionTitulo,
                          texto: visionTexto,
                        ),
                        const SizedBox(height: 30),
                        _buildInfoSection(
                          titulo: objetivoTitulo,
                          texto: objetivoTexto,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoSection({required String titulo, required String texto}) {
    return Column(
      children: [
        Text(
          titulo,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          texto,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 19,
            color: Colors.black,
            height: 1.2, // Interlineado
          ),
        ),
      ],
    );
  }
}
