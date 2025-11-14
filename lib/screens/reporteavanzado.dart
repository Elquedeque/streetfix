import 'package:flutter/material.dart';

class ReporteAvanzadoScreen extends StatelessWidget {
  const ReporteAvanzadoScreen({super.key});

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
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. AppBar personalizada
              _buildCustomAppBar(context),

              // 2. Imagen del Mapa
              Image.asset(
                'assets/map_image.png', // <-- Debes tener esta imagen
                height: 200, // Altura fija para el mapa
                width: double.infinity,
                fit: BoxFit.cover,
              ),

              // 3. Tarjeta de Formulario
              Expanded(
                child: Container(
                  // Bordes redondeados solo arriba
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.5),
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(30.0),
                    ),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(25),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildTextFieldLabel("Ciudad:"),
                        _buildTextField(),
                        const SizedBox(height: 15),
                        _buildTextFieldLabel("Colonia:"),
                        _buildTextField(),
                        const SizedBox(height: 15),
                        _buildTextFieldLabel("Calle:"),
                        _buildTextField(),
                        const SizedBox(height: 15),
                        _buildTextFieldLabel("Calle:"),
                        _buildTextField(),
                        const SizedBox(height: 15),
                        _buildTextFieldLabel("Descripcion:"),
                        _buildTextField(),
                        const SizedBox(height: 20),
                        Center(
                          child: IconButton(
                            icon: const Icon(
                              Icons.add_a_photo_outlined,
                              size: 50,
                              color: Colors.black54,
                            ),
                            onPressed: () {
                              // Lógica para seleccionar imagen
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // 4. Botón de Enviar (footer)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 15),
                color: const Color(0xFF448AFF), // Azul intermedio
                child: IconButton(
                  icon: const Icon(Icons.send, color: Colors.white, size: 35),
                  onPressed: () {
                    // Lógica de enviar reporte
                  },
                ),
              ),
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
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, size: 28),
            onPressed: () => Navigator.of(context).pop(),
          ),
          const Text(
            "Reporte Avanzado",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildTextFieldLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildTextField() {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: TextField(
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.all(12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
